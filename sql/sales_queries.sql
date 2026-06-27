
-- ============================================================
-- RETAIL SALES PERFORMANCE ANALYSIS — SQL Queries
-- Database: data/sales.db
-- Tables: sales, salespeople, products
-- ============================================================

-- 1. BUSINESS SUMMARY KPIs
SELECT
    COUNT(*)                            AS total_transactions,
    COUNT(DISTINCT salesperson_id)      AS total_salespeople,
    COUNT(DISTINCT product_id)          AS total_products,
    ROUND(SUM(revenue), 2)              AS total_revenue,
    ROUND(AVG(revenue), 2)              AS avg_transaction_value
FROM sales;

-- 2. YEAR-OVER-YEAR REVENUE GROWTH
SELECT
    year,
    ROUND(SUM(revenue), 2)              AS total_revenue,
    ROUND(SUM(revenue) * 100.0 /
        SUM(SUM(revenue)) OVER (), 1)   AS pct_of_total
FROM sales
GROUP BY year
ORDER BY year;

-- 3. REVENUE BY REGION
SELECT
    region,
    ROUND(SUM(revenue), 2)              AS total_revenue,
    ROUND(SUM(revenue) * 100.0 /
        SUM(SUM(revenue)) OVER (), 1)   AS pct_of_total_revenue
FROM sales
GROUP BY region
ORDER BY total_revenue DESC;

-- 4. SALESPERSON RANKINGS WITH WINDOW FUNCTION
SELECT
    salesperson,
    region,
    ROUND(SUM(revenue), 2)                          AS total_revenue,
    RANK() OVER (ORDER BY SUM(revenue) DESC)        AS overall_rank,
    RANK() OVER (PARTITION BY region
                 ORDER BY SUM(revenue) DESC)        AS rank_in_region
FROM sales
GROUP BY salesperson, region
ORDER BY overall_rank;

-- 5. QUARTERLY PERFORMANCE WITH LAG
WITH quarterly AS (
    SELECT year, quarter,
           ROUND(SUM(revenue), 2)       AS quarterly_revenue
    FROM sales
    GROUP BY year, quarter
)
SELECT
    year, quarter, quarterly_revenue,
    LAG(quarterly_revenue) OVER (
        ORDER BY year, quarter)         AS prev_quarter_revenue,
    ROUND((quarterly_revenue -
        LAG(quarterly_revenue) OVER (
        ORDER BY year, quarter))
        * 100.0 /
        LAG(quarterly_revenue) OVER (
        ORDER BY year, quarter), 1)     AS qoq_growth_pct
FROM quarterly
ORDER BY year, quarter;
