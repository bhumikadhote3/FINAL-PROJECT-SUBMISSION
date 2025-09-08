
-- analysis_queries.sql
-- 1) Profit margin by category and sub-category
SELECT category, sub_category,
       SUM(revenue) AS total_revenue,
       SUM(profit) AS total_profit,
       ROUND(100.0 * SUM(profit) / SUM(revenue),2) AS profit_margin_pct
FROM sales
GROUP BY category, sub_category
ORDER BY profit_margin_pct DESC;

-- 2) Top 10 slow-moving products (highest inventory_days and low sales volume)
SELECT product_id, product_name, category, sub_category,
       AVG(inventory_days) AS avg_inventory_days,
       SUM(quantity) AS total_quantity_sold,
       SUM(stock_level) AS current_stock
FROM sales
GROUP BY product_id, product_name
HAVING total_quantity_sold < 50
ORDER BY avg_inventory_days DESC
LIMIT 10;

-- 3) Correlation table: inventory days vs profit margin by product
SELECT product_id, product_name,
       AVG(inventory_days) AS avg_inventory_days,
       ROUND(100.0 * SUM(profit) / SUM(revenue),2) AS profit_margin_pct
FROM sales
GROUP BY product_id, product_name
ORDER BY avg_inventory_days DESC
LIMIT 50;

-- 4) Seasonal behavior: monthly sales for each category
SELECT order_month, category, SUM(revenue) AS month_revenue, SUM(quantity) AS month_qty
FROM sales
GROUP BY order_month, category
ORDER BY order_month ASC;

-- 5) Overstock detection: products with high stock and low turnover
SELECT product_id, product_name, category, sub_category,
       SUM(stock_level) AS total_stock,
       SUM(quantity) AS total_quantity_sold,
       CASE WHEN SUM(quantity)=0 THEN NULL ELSE ROUND(1.0*SUM(stock_level)/SUM(quantity),2) END AS stock_to_sales_ratio
FROM sales
GROUP BY product_id, product_name
HAVING total_quantity_sold < 100
ORDER BY stock_to_sales_ratio DESC
LIMIT 20;
