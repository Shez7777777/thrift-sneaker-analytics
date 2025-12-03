-- ============================================================================
-- SNEAKER ANALYTICS SQL QUERIES - 10,000 RECORDS
-- Muhammad Shahzad - Application Code: 362
-- ============================================================================

-- Query 1: Top 20 Selling Models by Profit
SELECT model, brand, COUNT(*) AS units_sold,
       SUM(sell_price) AS revenue, SUM(profit) AS total_profit,
       ROUND(AVG(roi_pct), 2) AS avg_roi_pct
FROM sneaker_sales
GROUP BY model, brand
ORDER BY total_profit DESC
LIMIT 20;

-- Query 2: Revenue by Brand
SELECT brand,
       COUNT(*) AS units_sold,
       SUM(sell_price) AS revenue,
       SUM(profit) AS total_profit,
       ROUND(AVG(roi_pct), 2) AS avg_roi_pct,
       ROUND(AVG(days_in_inventory), 1) AS avg_days_held
FROM sneaker_sales
GROUP BY brand
ORDER BY revenue DESC;

-- Query 3: Average Holding Time by Brand
SELECT brand,
       ROUND(AVG(days_in_inventory), 1) AS avg_days_in_inventory,
       MIN(days_in_inventory) AS min_days,
       MAX(days_in_inventory) AS max_days
FROM sneaker_sales
GROUP BY brand
ORDER BY avg_days_in_inventory ASC;

-- Query 4: Top 20 ROI Models (Min 10 Sales)
SELECT model, brand,
       COUNT(*) AS times_sold,
       ROUND(AVG(profit), 0) AS avg_profit,
       ROUND(AVG(roi_pct), 2) AS avg_roi_pct
FROM sneaker_sales
GROUP BY model, brand
HAVING times_sold >= 10
ORDER BY avg_roi_pct DESC
LIMIT 20;

-- Query 5: Monthly Sales Trend
SELECT sell_month AS month,
       COUNT(*) AS units_sold,
       SUM(sell_price) AS revenue,
       SUM(profit) AS profit
FROM sneaker_sales
GROUP BY sell_month
ORDER BY sell_month;

-- Query 6: Source Performance Analysis
SELECT source,
       COUNT(*) AS units_sold,
       SUM(sell_price) AS revenue,
       SUM(profit) AS total_profit,
       ROUND(AVG(roi_pct), 2) AS avg_roi_pct
FROM sneaker_sales
GROUP BY source
ORDER BY total_profit DESC;

-- Query 7: Size Analysis
SELECT size,
       COUNT(*) AS units_sold,
       SUM(profit) AS total_profit,
       ROUND(AVG(days_in_inventory), 1) AS avg_days_held
FROM sneaker_sales
GROUP BY size
ORDER BY units_sold DESC;

-- Query 8: Best Models to Stock (High ROI + Fast Turnover)
SELECT model, brand,
       COUNT(*) AS units_sold,
       ROUND(AVG(roi_pct), 2) AS avg_roi_pct,
       ROUND(AVG(days_in_inventory), 1) AS avg_days_held,
       SUM(profit) AS total_profit
FROM sneaker_sales
GROUP BY model, brand
HAVING units_sold >= 15 AND avg_days_held <= 20
ORDER BY avg_roi_pct DESC
LIMIT 15;
