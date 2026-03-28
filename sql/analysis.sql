-- SQL code for the Pharmaceutical Sales Data Pipeline project

-- Query 1: Total sales revenue per product
SELECT
    p.product_name,
    SUM(s.quantity * s.price_per_unit) AS total_revenue
FROM sales s
JOIN products p ON s.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_revenue DESC;

-- Query 2: Monthly sales trend
SELECT
    DATE_FORMAT(s.sale_date, '%Y-%m') AS sales_month,
    SUM(s.quantity * s.price_per_unit) AS monthly_revenue
FROM sales s
GROUP BY sales_month
ORDER BY sales_month;

-- Query 3: Top 5 customers by sales volume
SELECT
    c.customer_name,
    SUM(s.quantity) AS total_quantity
FROM sales s
JOIN customers c ON s.customer_id = c.customer_id
GROUP BY c.customer_name
ORDER BY total_quantity DESC
LIMIT 5;
