CREATE TABLE public.outbox (
    event_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    media_id VARCHAR(100) NOT NULL,
    presigned_url TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE USER debezium
REPLICATION PASSWORD 'debezium';

GRANT SELECT ON public.outbox TO debezium;

CREATE PUBLICATION outbox_publication
FOR TABLE public.outbox
WITH (publish = 'insert');