CREATE TABLE item_photos (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  trip_id uuid NOT NULL REFERENCES trips(id) ON DELETE CASCADE,
  idea_id uuid UNIQUE REFERENCES idea_bucket_items(id) ON DELETE CASCADE,
  activity_id uuid UNIQUE REFERENCES activities(id) ON DELETE CASCADE,
  lodging_id uuid UNIQUE REFERENCES lodging(id) ON DELETE CASCADE,
  food_id uuid UNIQUE REFERENCES food(id) ON DELETE CASCADE,
  image text NOT NULL,
  x double precision NOT NULL CHECK (x BETWEEN 0 AND 100),
  y double precision NOT NULL CHECK (y BETWEEN 0 AND 100),
  zoom double precision NOT NULL CHECK (zoom BETWEEN 1 AND 3),
  updated_at timestamptz NOT NULL DEFAULT now(),
  CONSTRAINT one_photo_owner CHECK (num_nonnulls(idea_id, activity_id, lodging_id, food_id) = 1)
);
--> statement-breakpoint
CREATE INDEX item_photos_trip_idx ON item_photos(trip_id);
