-- Subscription Spend Analysis — queries (anonymized portfolio version)
-- Tiered: foundations (1-4), intermediate (5-8), stretch (9-12, window functions).

-- 1. Total monthly spend on active subscriptions
-- This totals active monthly spend, proving basic filtering and aggregation.
SELECT ROUND(SUM(monthly_cost), 2) AS active_monthly_spend
FROM subscriptions
WHERE status = 'active';

-- 2. Subscription count by status
-- This counts subscriptions by status, proving GROUP BY summarization.
SELECT status, COUNT(*) AS n
FROM subscriptions
GROUP BY status;

-- 3. Spend by category (JOINs the categories lookup table)
-- This joins subscriptions to a category lookup and totals spend per category, proving multi-table joins.
SELECT c.category, COUNT(s.id) AS n_subs,
       ROUND(SUM(s.monthly_cost), 2) AS monthly_spend
FROM subscriptions s
JOIN categories c ON c.category = s.category
WHERE s.status = 'active'
GROUP BY c.category
ORDER BY monthly_spend DESC;

-- 4. Total potential savings from flagged easy cuts (active only)
-- This sums the flagged easy cuts, proving conditional filtering with a business rule.
SELECT ROUND(SUM(monthly_cost), 2) AS easy_cut_savings
FROM subscriptions
WHERE easy_cut = 1 AND status = 'active';

-- 5. Five most expensive active subscriptions
-- This lists the five priciest active subscriptions, proving sorting and LIMIT.
SELECT name, monthly_cost, category
FROM subscriptions
WHERE status = 'active'
ORDER BY monthly_cost DESC
LIMIT 5;

-- 6. Average cost per category, only categories averaging over $10/mo
-- This averages cost by category and keeps only categories over $10, proving HAVING on grouped results.
SELECT category, COUNT(*) AS n,
       ROUND(AVG(monthly_cost), 2) AS avg_cost
FROM subscriptions
WHERE status = 'active'
GROUP BY category
HAVING AVG(monthly_cost) > 10
ORDER BY avg_cost DESC;

-- 7. Subscriptions above their category's average cost
-- This uses a CTE to find subscriptions priced above their own category average, proving multi-step query logic.
WITH cat_avg AS (
    SELECT category, AVG(monthly_cost) AS avg_cost
    FROM subscriptions
    WHERE status = 'active'
    GROUP BY category
)
SELECT s.name, s.category, s.monthly_cost,
       ROUND(ca.avg_cost, 2) AS category_avg
FROM subscriptions s
JOIN cat_avg ca ON ca.category = s.category
WHERE s.status = 'active' AND s.monthly_cost > ca.avg_cost
ORDER BY s.monthly_cost DESC;

-- 8. Failing or unidentified charges worth investigating
-- This flags failing, cancelled, or uncategorized charges, proving OR conditions for data-quality checks.
SELECT name, monthly_cost, status, category
FROM subscriptions
WHERE status IN ('failing', 'cancelled') OR category = 'Other';

-- 9. Rank every active subscription by cost (window function)
-- This ranks every active subscription by cost with RANK(), proving window functions.
SELECT name, category, monthly_cost,
       RANK() OVER (ORDER BY monthly_cost DESC) AS cost_rank
FROM subscriptions
WHERE status = 'active';

-- 10. Running total of monthly spend, most expensive first (window function)
-- This builds a running total from most to least expensive, proving SUM() OVER with an explicit window frame.
SELECT name, monthly_cost,
       ROUND(SUM(monthly_cost) OVER (
           ORDER BY monthly_cost DESC
           ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
       ), 2) AS running_total
FROM subscriptions
WHERE status = 'active'
ORDER BY monthly_cost DESC;

-- 11. Each subscription's share of total active spend (window function)
-- This calculates each subscription's percentage of total spend, proving window totals alongside row-level math.
SELECT name, monthly_cost,
       ROUND(100.0 * monthly_cost / SUM(monthly_cost) OVER (), 1) AS pct_of_total
FROM subscriptions
WHERE status = 'active'
ORDER BY pct_of_total DESC;

-- 12. Spend quartiles: which quarter of spenders is each subscription in?
-- This splits subscriptions into spend quartiles with NTILE(), proving distribution analysis.
SELECT name, monthly_cost,
       NTILE(4) OVER (ORDER BY monthly_cost DESC) AS spend_quartile
FROM subscriptions
WHERE status = 'active';
