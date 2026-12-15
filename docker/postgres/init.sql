-- Creates the per-service databases PayGrid expects on a fresh volume.
-- Runs automatically on first boot via /docker-entrypoint-initdb.d.
-- Each service then creates its own tables (ddl-auto: update).
-- Mirrors the database list in k8s/stateful/postgres.yaml.

CREATE DATABASE "paygrid-merchant-db";
CREATE DATABASE "paygrid-payment-db";
CREATE DATABASE "paygrid-operations-db";
CREATE DATABASE "paygrid-vault-db";
