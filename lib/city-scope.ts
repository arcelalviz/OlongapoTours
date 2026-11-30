import type {Destination, Event} from '@/lib/types';

/** Only Olongapo City proper; excludes Subic Bay Freeport Zone and other Zambales municipalities. */
export function isOlongapoCityDestination(place:Destination):boolean {
  return place.area.trim().toLowerCase() === 'olongapo city';
}

/** Exclude city/freeport mixed or province-wide events from the city-only photo gallery. */
export function isOlongapoCityEvent(event:Event):boolean {
  return event.location_label.trim().toLowerCase() === 'olongapo city';
}
