CREATE TABLE IF NOT EXISTS public.parts_history (
    part_code        TEXT PRIMARY KEY,
    part_name        TEXT,
    part_description TEXT,
    part_type        TEXT,
    part_status      TEXT,
    part_price       TEXT,
    part_quantity    INTEGER,
    cms_updated_at   TEXT,
    active_in_cms    BOOLEAN NOT NULL DEFAULT TRUE,
    first_seen_at    TIMESTAMPTZ NOT NULL DEFAULT now(),
    last_synced_at   TIMESTAMPTZ
);

CREATE INDEX IF NOT EXISTS idx_parts_history_active
    ON public.parts_history USING btree (active_in_cms);
