import 'server-only';
import {createClient} from '@/lib/supabase/server';
import {ensurePublicCatalog} from '@/lib/catalog-bootstrap';
import {bundledDestinations,bundledEvents,trustedPlaceImage,trustedEventImage} from '@/lib/bundled-catalog';
import type {Destination,Event,Story} from './types';

// Public pages are always readable even if a new Supabase project has not
// received the catalog seed yet. We seed an EMPTY table when possible, without
// touching existing records or requiring anything from Byethost.
async function catalogRows<T extends Destination|Event>(table:'destinations'|'tourism_events') {
  const bundled=(table==='destinations'?bundledDestinations:bundledEvents) as T[];
  let db;
  try { db=await createClient(); } catch { return bundled; }
  const order=table==='destinations'?'sort_order':'month_number';
  let {data,error}=await db.from(table).select('*').eq('is_published',true).order(order);
  if(!error && (!data || data.length===0)) {
    try {
      await ensurePublicCatalog();
      ({data,error}=await db.from(table).select('*').eq('is_published',true).order(order));
    } catch { /* Missing schema or credentials: use the shipped content. */ }
  }
  if(error) return bundled;
  // Merge missing rows without resurrecting records an admin intentionally hid.
  // The service-role view can distinguish "deleted/never imported" from "unpublished".
  try {
    const {adminClient}=await import('@/lib/supabase/admin');
    const {data:all,error:readError}=await adminClient().from(table).select('slug');
    if(!readError && all){
      const known=new Set(all.map(row=>row.slug));
      const merged=[...(data||[]) as T[],...bundled.filter(row=>!known.has(row.slug))];
      return merged.sort((a,b)=>table==='destinations'
        ? (a as Destination).sort_order-(b as Destination).sort_order
        : ['January','February','March','April','May','June','July','August','September','October','November','December'].indexOf((a as Event).month_label)-['January','February','March','April','May','June','July','August','September','October','November','December'].indexOf((b as Event).month_label));
    }
  } catch { /* Service role not configured; public content remains usable. */ }
  // The five locations requested in this release should also appear in the
  // returned catalog on older Supabase deployments that lack migration 006.
  // Keep this fallback narrowly scoped rather than reintroducing any other
  // location deliberately unpublished by an administrator.
  if (table === 'destinations' && data?.length) {
    const newSlugs = new Set(['olongapo-civic-center','dove-monument-kalapati',
      'tatlong-krus-sta-rita','driftwood-beach-resort','mampueng-falls']);
    const known = new Set(data.map(row => row.slug));
    const missing = bundledDestinations.filter(row => newSlugs.has(row.slug) && !known.has(row.slug));
    return [...data as T[], ...missing as T[]].sort((a,b)=>(a as Destination).sort_order - (b as Destination).sort_order);
  }
  return data?.length ? data as T[] : bundled;
}

export async function destinations(featured=false){
  const data=(await catalogRows<Destination>('destinations')).map(trustedPlaceImage);
  return featured?data.filter(x=>x.is_featured):data;
}
export async function events(){return (await catalogRows<Event>('tourism_events')).map(trustedEventImage)}
export async function destination(slug:string){return (await destinations()).find(x=>x.slug===slug)||null}
export async function event(slug:string){return (await events()).find(x=>x.slug===slug)||null}
export async function stories(limit=30) {
  try {
    const db = await createClient();
    const { data: rows, error: reviewError } = await db.from('reviews')
      .select('id,title,body,place_name,rating,visit_date,created_at,user_id')
      .eq('status','published').order('created_at',{ascending:false}).limit(limit);
    if (reviewError) {
      console.error('[stories] Public review query failed', {code: reviewError.code, message: reviewError.message});
      return [] as Story[];
    }
    if (!rows?.length) return [] as Story[];
    const ids = rows.map(r => r.id);
    const {data: photos, error: photoError} = await db.from('review_photos')
      .select('id,review_id,public_url,alt_text').in('review_id', ids);
    if (photoError) console.error('[stories] Public photos query failed', {code: photoError.code, message: photoError.message});
    const byReview = new Map<string, {id:string;public_url:string;alt_text:string|null}[]>();
    for (const photo of photos || []) {
      const list = byReview.get(photo.review_id) || [];
      list.push({id:photo.id,public_url:photo.public_url,alt_text:photo.alt_text});
      byReview.set(photo.review_id, list);
    }
    return rows.map(r => ({...r, review_photos: byReview.get(r.id) || [], profiles: null})) as Story[];
  } catch (err) {
    console.error('[stories] Public query unavailable', err instanceof Error ? err.message : 'unknown');
    return [] as Story[];
  }
}
