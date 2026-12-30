-- KAN-4: people and roles tables for PostgreSQL database kan1.
-- Run:
--   psql -d kan1 -f db/schema.sql

CREATE TABLE roles (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    role TEXT NOT NULL UNIQUE
);

CREATE TABLE people (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    gender TEXT,
    phone TEXT,
    address TEXT,
    email TEXT,
    bday DATE,
    role_id INTEGER NOT NULL REFERENCES roles(id)
);

INSERT INTO roles (role) VALUES
    ('Pastor'),
    ('Junior Pastor'),
    ('Deacon'),
    ('Minister'),
    ('Church Member');
