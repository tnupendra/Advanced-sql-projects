-- File: 05_reporting_queries.sql
-- Purpose: Analytical queries for business insights

-- Total Sales by Product
SELECT
    p.product_name,
    SUM(f.total_amount) AS total_sales
FROM fact_sales f
JOIN dim_product p ON f.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_sales DESC;

-- Sales by City
SELECT
    c.city,
    SUM(f.total_amount) AS city_sales
FROM fact_sales f
JOIN dim_customer c ON f.customer_id = c.customer_id
GROUP BY c.city
ORDER BY city_sales DESC;

-- Monthly Sales Trend
SELECT
    d.year,
    d.month,
    SUM(f.total_amount) AS monthly_sales
FROM fact_sales f
JOIN dim_date d ON f.date_id = d.date_id
GROUP BY d.year, d.month
ORDER BY d.year, d.month;
