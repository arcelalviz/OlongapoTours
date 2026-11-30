-- Olongapo City additions: preserves account data, events, and existing admin-supplied photographs.
BEGIN;

INSERT INTO public.destinations (slug, name, category, area, location_label, excerpt, description, travel_tip, image_url, image_source_url, image_credit, map_query, is_featured, is_published, sort_order) VALUES
('marikit-park', 'Marikit Park', 'Parks & Heritage', 'Olongapo City', 'Marikit Park, Hospital Road / Rizal Avenue, East Tapinac, Olongapo City, Philippines', 'A longstanding city park with shade, a playground, and a public artwork honoring Filipino workers.', 'Marikit Park is a well-known public green space in East Tapinac, near SM City Olongapo Central. Its grounds include a memorial artwork honoring workers and an aircraft display. The photograph is an archival view of the actual park.', 'A relaxed daytime stop; verify current park access before visiting.', 'https://commons.wikimedia.org/wiki/Special:FilePath/0001jfEast%20West%20Bajac-bajac%20Park%20Tapinac%20Olongapo%20City%20Zambalesfvf%2030.JPG?width=960', 'https://commons.wikimedia.org/wiki/File:0001jfEast_West_Bajac-bajac_Park_Tapinac_Olongapo_City_Zambalesfvf_30.JPG', 'Judgefloro · Wikimedia Commons · CC license on source page (2015)', 'Marikit Park, Hospital Road, East Tapinac, Olongapo City, Philippines', false, true, 5)
ON CONFLICT (slug) DO UPDATE SET
    name=COALESCE(NULLIF(public.destinations.name, ''), EXCLUDED.name),
    category=COALESCE(NULLIF(public.destinations.category, ''), EXCLUDED.category),
    area=COALESCE(NULLIF(public.destinations.area, ''), EXCLUDED.area),
    location_label=COALESCE(NULLIF(public.destinations.location_label, ''), EXCLUDED.location_label),
    excerpt=COALESCE(NULLIF(public.destinations.excerpt, ''), EXCLUDED.excerpt),
    description=COALESCE(NULLIF(public.destinations.description, ''), EXCLUDED.description),
    travel_tip=COALESCE(NULLIF(public.destinations.travel_tip, ''), EXCLUDED.travel_tip),
    map_query=COALESCE(NULLIF(public.destinations.map_query, ''), EXCLUDED.map_query),
    image_url=COALESCE(public.destinations.image_url, EXCLUDED.image_url),
    image_source_url=COALESCE(public.destinations.image_source_url, EXCLUDED.image_source_url),
    image_credit=COALESCE(public.destinations.image_credit, EXCLUDED.image_credit);

INSERT INTO public.destinations (slug, name, category, area, location_label, excerpt, description, travel_tip, image_url, image_source_url, image_credit, map_query, is_featured, is_published, sort_order) VALUES
('olongapo-civic-center', 'Olongapo Civic Center', 'Civic & Culture', 'Olongapo City', 'Civic Center Compound, Rizal Avenue, East Tapinac, Olongapo City, Philippines', 'A community facility home to the city library and other local cultural services.', 'The Olongapo City Civic Center compound on Rizal Avenue houses the city public library and civic and cultural facilities. The building and operations can change; confirm the currently open spaces with the city.', 'Check library and facility schedules before visiting.', NULL, NULL, NULL, 'Olongapo City Civic Center, Rizal Avenue, East Tapinac, Olongapo City, Philippines', false, true, 51)
ON CONFLICT (slug) DO UPDATE SET
    name=COALESCE(NULLIF(public.destinations.name, ''), EXCLUDED.name),
    category=COALESCE(NULLIF(public.destinations.category, ''), EXCLUDED.category),
    area=COALESCE(NULLIF(public.destinations.area, ''), EXCLUDED.area),
    location_label=COALESCE(NULLIF(public.destinations.location_label, ''), EXCLUDED.location_label),
    excerpt=COALESCE(NULLIF(public.destinations.excerpt, ''), EXCLUDED.excerpt),
    description=COALESCE(NULLIF(public.destinations.description, ''), EXCLUDED.description),
    travel_tip=COALESCE(NULLIF(public.destinations.travel_tip, ''), EXCLUDED.travel_tip),
    map_query=COALESCE(NULLIF(public.destinations.map_query, ''), EXCLUDED.map_query),
    image_url=COALESCE(public.destinations.image_url, EXCLUDED.image_url),
    image_source_url=COALESCE(public.destinations.image_source_url, EXCLUDED.image_source_url),
    image_credit=COALESCE(public.destinations.image_credit, EXCLUDED.image_credit);

INSERT INTO public.destinations (slug, name, category, area, location_label, excerpt, description, travel_tip, image_url, image_source_url, image_credit, map_query, is_featured, is_published, sort_order) VALUES
('dove-monument-kalapati', 'Dove Monument (Kalapati)', 'Heritage', 'Olongapo City', 'Jose Abad Santos Avenue, Barangay New Cabalan, Olongapo City, Philippines', 'A roadside local landmark also known as Kalapati in New Cabalan.', 'The Dove Monument (Kalapati) is a distinctive landmark beside Jose Abad Santos Avenue in Barangay New Cabalan. It is a recognizable point of reference for local visitors and commuters.', 'This is near a major road: view it from a safe pedestrian location.', NULL, NULL, NULL, 'The Dove Monument (Kalapati), Jose Abad Santos Avenue, New Cabalan, Olongapo City, Philippines', false, true, 52)
ON CONFLICT (slug) DO UPDATE SET
    name=COALESCE(NULLIF(public.destinations.name, ''), EXCLUDED.name),
    category=COALESCE(NULLIF(public.destinations.category, ''), EXCLUDED.category),
    area=COALESCE(NULLIF(public.destinations.area, ''), EXCLUDED.area),
    location_label=COALESCE(NULLIF(public.destinations.location_label, ''), EXCLUDED.location_label),
    excerpt=COALESCE(NULLIF(public.destinations.excerpt, ''), EXCLUDED.excerpt),
    description=COALESCE(NULLIF(public.destinations.description, ''), EXCLUDED.description),
    travel_tip=COALESCE(NULLIF(public.destinations.travel_tip, ''), EXCLUDED.travel_tip),
    map_query=COALESCE(NULLIF(public.destinations.map_query, ''), EXCLUDED.map_query),
    image_url=COALESCE(public.destinations.image_url, EXCLUDED.image_url),
    image_source_url=COALESCE(public.destinations.image_source_url, EXCLUDED.image_source_url),
    image_credit=COALESCE(public.destinations.image_credit, EXCLUDED.image_credit);

INSERT INTO public.destinations (slug, name, category, area, location_label, excerpt, description, travel_tip, image_url, image_source_url, image_credit, map_query, is_featured, is_published, sort_order) VALUES
('tatlong-krus-sta-rita', 'Tatlong Krus (Mt. Balimpuyo)', 'Nature & Heritage', 'Olongapo City', 'Sitio Tabacuhan, Barangay Santa Rita, Olongapo City, Philippines', 'A three-cross hilltop landmark associated with local Holy Week visits.', 'Tatlong Krus sits on Balimpuyo Ridge above Sitio Tabacuhan in Barangay Santa Rita. The three crosses are associated with local religious observance and mountain views. This listing is informational and does not certify a safe or open trail.', 'Check local trail conditions, access permissions, and weather with barangay authorities before traveling.', NULL, NULL, NULL, 'Tatlong Krus, Tabacuhan, Santa Rita, Olongapo City, Philippines', false, true, 53)
ON CONFLICT (slug) DO UPDATE SET
    name=COALESCE(NULLIF(public.destinations.name, ''), EXCLUDED.name),
    category=COALESCE(NULLIF(public.destinations.category, ''), EXCLUDED.category),
    area=COALESCE(NULLIF(public.destinations.area, ''), EXCLUDED.area),
    location_label=COALESCE(NULLIF(public.destinations.location_label, ''), EXCLUDED.location_label),
    excerpt=COALESCE(NULLIF(public.destinations.excerpt, ''), EXCLUDED.excerpt),
    description=COALESCE(NULLIF(public.destinations.description, ''), EXCLUDED.description),
    travel_tip=COALESCE(NULLIF(public.destinations.travel_tip, ''), EXCLUDED.travel_tip),
    map_query=COALESCE(NULLIF(public.destinations.map_query, ''), EXCLUDED.map_query),
    image_url=COALESCE(public.destinations.image_url, EXCLUDED.image_url),
    image_source_url=COALESCE(public.destinations.image_source_url, EXCLUDED.image_source_url),
    image_credit=COALESCE(public.destinations.image_credit, EXCLUDED.image_credit);

INSERT INTO public.destinations (slug, name, category, area, location_label, excerpt, description, travel_tip, image_url, image_source_url, image_credit, map_query, is_featured, is_published, sort_order) VALUES
('driftwood-beach-resort', 'Driftwood Beach Resort', 'Beach & Leisure', 'Olongapo City', 'Olongapo City Beach, Olongapo City, Philippines', 'A seaside resort in Olongapo with an open-water view and a beachfront pavilion.', 'Driftwood Beach Resort is a locally listed beachfront property along the Olongapo coastline. This photo was provided by the site owner as an image of the resort, and its subject has not been independently confirmed from the original photographer.', 'Confirm current opening hours, bookings, shoreline access, and entrance fees directly with the operator.', '/photos/olongapo/driftwood-beach-resort.webp', 'contributed:driftwood-beach-resort', 'Photo supplied by site owner · Identified as Driftwood Beach Resort', 'Driftwood Beach Resort, Olongapo City, Philippines', true, true, 54)
ON CONFLICT (slug) DO UPDATE SET
    name=COALESCE(NULLIF(public.destinations.name, ''), EXCLUDED.name),
    category=COALESCE(NULLIF(public.destinations.category, ''), EXCLUDED.category),
    area=COALESCE(NULLIF(public.destinations.area, ''), EXCLUDED.area),
    location_label=COALESCE(NULLIF(public.destinations.location_label, ''), EXCLUDED.location_label),
    excerpt=COALESCE(NULLIF(public.destinations.excerpt, ''), EXCLUDED.excerpt),
    description=COALESCE(NULLIF(public.destinations.description, ''), EXCLUDED.description),
    travel_tip=COALESCE(NULLIF(public.destinations.travel_tip, ''), EXCLUDED.travel_tip),
    map_query=COALESCE(NULLIF(public.destinations.map_query, ''), EXCLUDED.map_query),
    image_url=COALESCE(public.destinations.image_url, EXCLUDED.image_url),
    image_source_url=COALESCE(public.destinations.image_source_url, EXCLUDED.image_source_url),
    image_credit=COALESCE(public.destinations.image_credit, EXCLUDED.image_credit);

INSERT INTO public.destinations (slug, name, category, area, location_label, excerpt, description, travel_tip, image_url, image_source_url, image_credit, map_query, is_featured, is_published, sort_order) VALUES
('mampueng-falls', 'Mampueng Falls', 'Nature', 'Olongapo City', 'Sitio Mampueng, Barangay Old Cabalan, Olongapo City, Philippines (general area; waterfall pin unverified)', 'A waterfall associated with the Old Cabalan forest area of Olongapo.', 'Mampueng Falls is associated with the upland Mampueng area of Old Cabalan. The site owner supplied this waterfall photo. The exact access point and waterfall coordinates have not been independently confirmed; the map link shows the general locality rather than an established trailhead.', 'Verify that public access is allowed and ask local authorities about current trail and weather conditions.', '/photos/olongapo/mampueng-falls.webp', 'contributed:mampueng-falls', 'Photo supplied by site owner · Identified as Mampueng Falls', 'Sitio Mampueng, Old Cabalan, Olongapo City, Philippines', true, true, 55)
ON CONFLICT (slug) DO UPDATE SET
    name=COALESCE(NULLIF(public.destinations.name, ''), EXCLUDED.name),
    category=COALESCE(NULLIF(public.destinations.category, ''), EXCLUDED.category),
    area=COALESCE(NULLIF(public.destinations.area, ''), EXCLUDED.area),
    location_label=COALESCE(NULLIF(public.destinations.location_label, ''), EXCLUDED.location_label),
    excerpt=COALESCE(NULLIF(public.destinations.excerpt, ''), EXCLUDED.excerpt),
    description=COALESCE(NULLIF(public.destinations.description, ''), EXCLUDED.description),
    travel_tip=COALESCE(NULLIF(public.destinations.travel_tip, ''), EXCLUDED.travel_tip),
    map_query=COALESCE(NULLIF(public.destinations.map_query, ''), EXCLUDED.map_query),
    image_url=COALESCE(public.destinations.image_url, EXCLUDED.image_url),
    image_source_url=COALESCE(public.destinations.image_source_url, EXCLUDED.image_source_url),
    image_credit=COALESCE(public.destinations.image_credit, EXCLUDED.image_credit);

COMMIT;
