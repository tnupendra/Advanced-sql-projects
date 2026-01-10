-- File: 04_etl_process.sql
-- Purpose: ETL logic to load data from staging into the warehouse

-- Load Date Dimension
INSERT INTO dim_date (full_date, year, month, day)
SELECT DISTINCT
    sale_date,
    YEAR(sale_date),
    MONTH(sale_date),
    DAY(sale_date)
FROM stg_sales;

-- Load Product Dimension
INSERT INTO dim_product (product_name)
SELECT DISTINCT product_name
FROM stg_sales;

-- Load Customer Dimension
INSERT INTO dim_customer (customer_name, city)
SELECT DISTINCT customer_name, city
FROM stg_sales;

-- Load Fact Table
INSERT INTO fact_sales (date_id, product_id, customer_id, quantity, total_amount)
SELECT
    d.date_id,
    p.product_id,
    c.customer_id,
    s.quantity,
    s.total_amount
FROM stg_sales s
JOIN dim_date d ON s.sale_date = d.full_date
JOIN dim_product p ON s.product_name = p.product_name
JOIN dim_customer c ON s.customer_name = c.customer_name;
