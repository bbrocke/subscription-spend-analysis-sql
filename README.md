# Subscription Spend Analysis (SQL)

A from-scratch SQL portfolio project: I audited my own subscription spending —
32 subscriptions tracked across 11 categories — and answered real questions with SQL.
Merchant names are anonymized in this public version; amounts, categories, and
statuses are unchanged.

## The questions

- What am I actually spending per month on active subscriptions? ($361.47)
- Which categories eat the most money? (Other, then Education, then AI Tools)
- How much could I save by cutting the flagged easy cuts? ($162.12/month)
- Which subscriptions cost more than their category's average? (12 of 29 active)
- How is the spend distributed — what share does each subscription take?

## What's here

| File | What it is |
|---|---|
| `schema.sql` | Two tables: `subscriptions` and a `categories` lookup (with a foreign key) |
| `seed.sql` | Anonymized dataset — 32 subscriptions (unknown amounts are `NULL`) |
| `queries.sql` | 12 tiered queries, each with a one-sentence explanation |
| `RESULTS.md` | Verified output for every query |

## Techniques demonstrated

- Filtering, sorting, `GROUP BY` / `HAVING`, aggregate functions
- `JOIN` against a lookup table, CTEs (`WITH`)
- Window functions: `RANK()`, running totals with `SUM() OVER (...)`, `NTILE()`
- `NULL` handling (unknown amounts excluded from sums automatically)

## How to run it (free)

1. Install [DB Browser for SQLite](https://sqlitebrowser.org/) (free, Mac/Windows).
2. New database → open `schema.sql` in the Execute SQL tab → run it.
3. Same for `seed.sql`, then `queries.sql` — run queries one at a time.

## Key findings

- $361.47/month across 29 active subscriptions; $162.12/month flagged as easy cuts.
- The single priciest subscription is 11.1% of all active spend.
- 6 charges are failing, cancelled, or uncategorized and worth investigating.

## What's next

- Add a `payments` table (one row per charge per month) for month-over-month trends with `LAG()`.
- Rebuild the category summary as a view.
