-- Creates the per-service databases Razorpay expects on a fresh volume.
-- Runs automatically on first boot via /docker-entrypoint-initdb.d.
-- Each service then creates its own tables (ddl-auto: update).
-- Mirrors the database list in k8s/stateful/postgres.yaml.

CREATE DATABASE "razorpay-merchant-db";
CREATE DATABASE "razorpay-payment-db";
CREATE DATABASE "razorpay-operations-db";
CREATE DATABASE "razorpay-vault-db";
