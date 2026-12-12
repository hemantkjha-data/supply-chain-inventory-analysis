-- Q1: SKUs below reorder level (stockout risk)
SELECT i.warehouse, i.sku, p.product_name, p.category, i.stock_qty, i.reorder_level, i.monthly_demand
FROM inventory i JOIN products p ON p.sku = i.sku
WHERE i.stock_qty < i.reorder_level ORDER BY i.stockout_days_quarter DESC LIMIT 20;
-- Q2: Dead stock — more than 6 months of demand sitting in stock
SELECT i.warehouse, i.sku, p.product_name, i.stock_qty, i.monthly_demand,
       i.stock_qty * p.unit_cost_inr AS capital_locked_inr
FROM inventory i JOIN products p ON p.sku = i.sku
WHERE i.stock_qty > i.monthly_demand * 6 ORDER BY capital_locked_inr DESC LIMIT 20;
-- Q3: Stockout-risk count by warehouse
SELECT warehouse, COUNT(*) AS at_risk_skus, ROUND(AVG(stockout_days_quarter),1) AS avg_stockout_days
FROM inventory WHERE stock_qty < reorder_level GROUP BY warehouse ORDER BY at_risk_skus DESC;
-- Q4: Average margin % by category
SELECT category, COUNT(*) AS skus,
       ROUND(100.0*AVG(1.0 - 1.0*unit_cost_inr/selling_price_inr),1) AS avg_margin_pct
FROM products GROUP BY category ORDER BY avg_margin_pct DESC;
-- Q5: Annual consumption value by SKU (input to ABC analysis)
SELECT p.sku, p.product_name, p.category,
       SUM(i.monthly_demand)*12 AS annual_units,
       SUM(i.monthly_demand)*12*p.unit_cost_inr AS annual_consumption_value_inr
FROM inventory i JOIN products p ON p.sku = i.sku
GROUP BY p.sku ORDER BY annual_consumption_value_inr DESC LIMIT 20;
-- Q6: Warehouse health summary
SELECT warehouse, COUNT(*) AS sku_locations, SUM(stock_qty) AS total_units,
       SUM(CASE WHEN stock_qty < reorder_level THEN 1 ELSE 0 END) AS at_risk,
       SUM(CASE WHEN stock_qty > monthly_demand*6 THEN 1 ELSE 0 END) AS dead_stock_locations
FROM inventory GROUP BY warehouse ORDER BY warehouse;