-- File: 01_staging_tables.sql
-- Purpose: Store raw, unprocessed sales data

CREATE TABLE stg_sales (
    sale_id INT,
    sale_date DATE,
    product_name VARCHAR(100),
    customer_name VARCHAR(100),
    city VARCHAR(50),
    quantity INT,
    total_amount DECIMAL(10,2)
);
