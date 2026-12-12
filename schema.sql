-- Subscription Spend Analysis — schema
-- SQLite. Run this first, then seed.sql, then queries.sql.

CREATE TABLE categories (
    category TEXT PRIMARY KEY,
    description TEXT
);

CREATE TABLE subscriptions (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    monthly_cost REAL,            -- NULL where the amount is unknown
    frequency TEXT,              -- monthly, yearly, etc.
    status TEXT NOT NULL,        -- active, cancelled, failing
    easy_cut INTEGER NOT NULL,   -- 1 = flagged as an easy cut, 0 = keep
    last_charged TEXT,           -- YYYY-MM-DD of last known charge
    category TEXT NOT NULL REFERENCES categories(category)
);
