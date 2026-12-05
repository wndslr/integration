CREATE TABLE IF NOT EXISTS spares_history (
    spare_code         VARCHAR(100) PRIMARY KEY,
    spare_name         TEXT,
    spare_description  TEXT,
    spare_type         VARCHAR(50),
    spare_status       VARCHAR(50),
    price              NUMERIC(12,2),
    quantity           INTEGER,
    cms_updated_at     DATE,
    is_deleted         BOOLEAN NOT NULL DEFAULT FALSE,
    first_seen_at      TIMESTAMP NOT NULL DEFAULT now(),
    last_synced_at     TIMESTAMP NOT NULL DEFAULT now()
);
