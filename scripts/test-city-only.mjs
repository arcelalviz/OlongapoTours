import {readFileSync} from 'node:fs';
const read = file => JSON.parse(readFileSync(new URL(file, import.meta.url), 'utf8'));
const catalog = read('../data/bundled-catalog.json');
const index = read('../data/verified-photo-index.json');
const isCity = item => (item.area ?? item.location_label) === 'Olongapo City';
const entries = Object.entries(index);
const photos = {place: [], event: []};
for (const [key, record] of entries) {
  const [kind, slug] = key.split('/');
  if (!['place','event'].includes(kind)) throw new Error(`Invalid image kind: ${key}`);
  const row = (kind === 'place' ? catalog.destinations : catalog.events).find(x => x.slug === slug);
  if (!row || !isCity(row)) throw new Error(`Outside Olongapo City: ${key}`);
  if (row.image_url !== record.url || row.image_source_url !== record.source) throw new Error(`Wrong image link: ${key}`);
  photos[kind].push(slug);
}
if (catalog.destinations.length !== 55 || catalog.events.length !== 18) throw new Error('Unexpected catalog record count');
if (photos.place.length !== 9 || photos.event.length !== 2) throw new Error('Unexpected city-only photo count');
for (const record of catalog.destinations) {
  if (!isCity(record) && (record.image_url || record.image_source_url)) throw new Error(`Outside-city destination image remains: ${record.slug}`);
}
for (const record of catalog.events) {
  if (!isCity(record) && (record.image_url || record.image_source_url)) throw new Error(`Outside-city event image remains: ${record.slug}`);
}
console.log('PASS — Olongapo City only');
console.log(`9 destination photos + 2 event photos = ${entries.length} unique curated image sources`);
console.log('Full admin catalog preserved: 55 destinations + 18 events');
