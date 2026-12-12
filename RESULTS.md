# Query results (verified)

Run against the anonymized seed data in this package. Merchant names are replaced with labels; amounts, categories, and statuses are unchanged.

## 1. Total monthly spend on active subscriptions

This totals active monthly spend, proving basic filtering and aggregation.

| active_monthly_spend |
|---|
| 361.47 |

## 2. Subscription count by status

This counts subscriptions by status, proving GROUP BY summarization.

| status | n |
|---|---|
| active | 29 |
| cancelled | 1 |
| failing | 2 |

## 3. Spend by category (JOINs the categories lookup table)

This joins subscriptions to a category lookup and totals spend per category, proving multi-table joins.

| category | n_subs | monthly_spend |
|---|---|---|
| Other | 3 | 84.99 |
| Education | 3 | 52.0 |
| AI Tools | 3 | 49.59 |
| Entertainment | 3 | 39.97 |
| Health & Wellness | 1 | 29.99 |
| Finance | 6 | 24.57 |
| Business | 3 | 23.42 |
| Cloud & Storage | 2 | 21.48 |
| Productivity | 3 | 18.15 |
| Creator Support | 1 | 9.74 |
| Shopping | 1 | 7.57 |

## 4. Total potential savings from flagged easy cuts (active only)

This sums the flagged easy cuts, proving conditional filtering with a business rule.

| easy_cut_savings |
|---|
| 162.12 |

## 5. Five most expensive active subscriptions

This lists the five priciest active subscriptions, proving sorting and LIMIT.

| name | monthly_cost | category |
|---|---|---|
| Subscription 28 | 39.99 | Other |
| Subscription 02 | 30.0 | Education |
| Subscription 03 | 29.99 | Health & Wellness |
| Subscription 30 | 25.0 | Other |
| Subscription 05 | 21.32 | AI Tools |

## 6. Average cost per category, only categories averaging over $10/mo

This averages cost by category and keeps only categories over $10, proving HAVING on grouped results.

| category | n | avg_cost |
|---|---|---|
| Health & Wellness | 1 | 29.99 |
| Other | 3 | 28.33 |
| Education | 3 | 17.33 |
| AI Tools | 3 | 16.53 |
| Entertainment | 3 | 13.32 |
| Cloud & Storage | 2 | 10.74 |

## 7. Subscriptions above their category's average cost

This uses a CTE to find subscriptions priced above their own category average, proving multi-step query logic.

| name | category | monthly_cost | category_avg |
|---|---|---|---|
| Subscription 28 | Other | 39.99 | 28.33 |
| Subscription 02 | Education | 30.0 | 17.33 |
| Subscription 05 | AI Tools | 21.32 | 16.53 |
| Subscription 17 | AI Tools | 21.28 | 16.53 |
| Subscription 27 | Entertainment | 16.18 | 13.32 |
| Subscription 31 | Business | 15.95 | 7.81 |
| Subscription 26 | Entertainment | 14.06 | 13.32 |
| Subscription 22 | Cloud & Storage | 10.83 | 10.74 |
| Subscription 09 | Finance | 9.99 | 6.14 |
| Subscription 10 | Finance | 8.99 | 6.14 |
| Subscription 11 | Productivity | 8.0 | 6.05 |
| Subscription 21 | Productivity | 7.0 | 6.05 |

## 8. Failing or unidentified charges worth investigating

This flags failing, cancelled, or uncategorized charges, proving OR conditions for data-quality checks.

| name | monthly_cost | status | category |
|---|---|---|---|
| Subscription 01 | 14.99 | failing | Finance |
| Subscription 04 | 25.0 | cancelled | Business |
| Subscription 06 | 20.0 | active | Other |
| Subscription 23 |  | failing | Finance |
| Subscription 28 | 39.99 | active | Other |
| Subscription 30 | 25.0 | active | Other |

## 9. Rank every active subscription by cost (window function)

This ranks every active subscription by cost with RANK(), proving window functions.

| name | category | monthly_cost | cost_rank |
|---|---|---|---|
| Subscription 28 | Other | 39.99 | 1 |
| Subscription 02 | Education | 30.0 | 2 |
| Subscription 03 | Health & Wellness | 29.99 | 3 |
| Subscription 30 | Other | 25.0 | 4 |
| Subscription 05 | AI Tools | 21.32 | 5 |
| Subscription 17 | AI Tools | 21.28 | 6 |
| Subscription 06 | Other | 20.0 | 7 |
| Subscription 27 | Entertainment | 16.18 | 8 |
| Subscription 31 | Business | 15.95 | 9 |
| Subscription 26 | Entertainment | 14.06 | 10 |
| Subscription 29 | Education | 12.0 | 11 |
| Subscription 22 | Cloud & Storage | 10.83 | 12 |
| Subscription 07 | Cloud & Storage | 10.65 | 13 |
| Subscription 08 | Education | 10.0 | 14 |
| Subscription 09 | Finance | 9.99 | 15 |
| Subscription 19 | Creator Support | 9.74 | 16 |
| Subscription 18 | Entertainment | 9.73 | 17 |
| Subscription 10 | Finance | 8.99 | 18 |
| Subscription 11 | Productivity | 8.0 | 19 |
| Subscription 20 | Shopping | 7.57 | 20 |
| Subscription 21 | Productivity | 7.0 | 21 |
| Subscription 12 | AI Tools | 6.99 | 22 |
| Subscription 13 | Business | 5.33 | 23 |
| Subscription 14 | Finance | 3.99 | 24 |
| Subscription 15 | Productivity | 3.15 | 25 |
| Subscription 32 | Business | 2.14 | 26 |
| Subscription 16 | Finance | 1.6 | 27 |
| Subscription 24 | Finance |  | 28 |
| Subscription 25 | Finance |  | 28 |

## 10. Running total of monthly spend, most expensive first (window function)

This builds a running total from most to least expensive, proving SUM() OVER with an explicit window frame.

| name | monthly_cost | running_total |
|---|---|---|
| Subscription 28 | 39.99 | 39.99 |
| Subscription 02 | 30.0 | 69.99 |
| Subscription 03 | 29.99 | 99.98 |
| Subscription 30 | 25.0 | 124.98 |
| Subscription 05 | 21.32 | 146.3 |
| Subscription 17 | 21.28 | 167.58 |
| Subscription 06 | 20.0 | 187.58 |
| Subscription 27 | 16.18 | 203.76 |
| Subscription 31 | 15.95 | 219.71 |
| Subscription 26 | 14.06 | 233.77 |
| Subscription 29 | 12.0 | 245.77 |
| Subscription 22 | 10.83 | 256.6 |
| Subscription 07 | 10.65 | 267.25 |
| Subscription 08 | 10.0 | 277.25 |
| Subscription 09 | 9.99 | 287.24 |
| Subscription 19 | 9.74 | 296.98 |
| Subscription 18 | 9.73 | 306.71 |
| Subscription 10 | 8.99 | 315.7 |
| Subscription 11 | 8.0 | 323.7 |
| Subscription 20 | 7.57 | 331.27 |
| Subscription 21 | 7.0 | 338.27 |
| Subscription 12 | 6.99 | 345.26 |
| Subscription 13 | 5.33 | 350.59 |
| Subscription 14 | 3.99 | 354.58 |
| Subscription 15 | 3.15 | 357.73 |
| Subscription 32 | 2.14 | 359.87 |
| Subscription 16 | 1.6 | 361.47 |
| Subscription 24 |  | 361.47 |
| Subscription 25 |  | 361.47 |

## 11. Each subscription's share of total active spend (window function)

This calculates each subscription's percentage of total spend, proving window totals alongside row-level math.

| name | monthly_cost | pct_of_total |
|---|---|---|
| Subscription 28 | 39.99 | 11.1 |
| Subscription 02 | 30.0 | 8.3 |
| Subscription 03 | 29.99 | 8.3 |
| Subscription 30 | 25.0 | 6.9 |
| Subscription 05 | 21.32 | 5.9 |
| Subscription 17 | 21.28 | 5.9 |
| Subscription 06 | 20.0 | 5.5 |
| Subscription 27 | 16.18 | 4.5 |
| Subscription 31 | 15.95 | 4.4 |
| Subscription 26 | 14.06 | 3.9 |
| Subscription 29 | 12.0 | 3.3 |
| Subscription 22 | 10.83 | 3.0 |
| Subscription 07 | 10.65 | 2.9 |
| Subscription 08 | 10.0 | 2.8 |
| Subscription 09 | 9.99 | 2.8 |
| Subscription 18 | 9.73 | 2.7 |
| Subscription 19 | 9.74 | 2.7 |
| Subscription 10 | 8.99 | 2.5 |
| Subscription 11 | 8.0 | 2.2 |
| Subscription 20 | 7.57 | 2.1 |
| Subscription 12 | 6.99 | 1.9 |
| Subscription 21 | 7.0 | 1.9 |
| Subscription 13 | 5.33 | 1.5 |
| Subscription 14 | 3.99 | 1.1 |
| Subscription 15 | 3.15 | 0.9 |
| Subscription 32 | 2.14 | 0.6 |
| Subscription 16 | 1.6 | 0.4 |
| Subscription 24 |  |  |
| Subscription 25 |  |  |

## 12. Spend quartiles: which quarter of spenders is each subscription in?

This splits subscriptions into spend quartiles with NTILE(), proving distribution analysis.

| name | monthly_cost | spend_quartile |
|---|---|---|
| Subscription 28 | 39.99 | 1 |
| Subscription 02 | 30.0 | 1 |
| Subscription 03 | 29.99 | 1 |
| Subscription 30 | 25.0 | 1 |
| Subscription 05 | 21.32 | 1 |
| Subscription 17 | 21.28 | 1 |
| Subscription 06 | 20.0 | 1 |
| Subscription 27 | 16.18 | 1 |
| Subscription 31 | 15.95 | 2 |
| Subscription 26 | 14.06 | 2 |
| Subscription 29 | 12.0 | 2 |
| Subscription 22 | 10.83 | 2 |
| Subscription 07 | 10.65 | 2 |
| Subscription 08 | 10.0 | 2 |
| Subscription 09 | 9.99 | 2 |
| Subscription 19 | 9.74 | 3 |
| Subscription 18 | 9.73 | 3 |
| Subscription 10 | 8.99 | 3 |
| Subscription 11 | 8.0 | 3 |
| Subscription 20 | 7.57 | 3 |
| Subscription 21 | 7.0 | 3 |
| Subscription 12 | 6.99 | 3 |
| Subscription 13 | 5.33 | 4 |
| Subscription 14 | 3.99 | 4 |
| Subscription 15 | 3.15 | 4 |
| Subscription 32 | 2.14 | 4 |
| Subscription 16 | 1.6 | 4 |
| Subscription 24 |  | 4 |
| Subscription 25 |  | 4 |
