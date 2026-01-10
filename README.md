# Advanced SQL Projects – Data Warehouse Design (MySQL)

## Overview
This repository demonstrates an end-to-end Data Warehouse design using MySQL.
The project simulates a real-world retail analytics system, covering data modeling,
ETL processes, and analytical reporting.

## Project: Retail Sales Data Warehouse
The objective of this project is to transform raw sales data into a structured
data warehouse using a star schema to enable efficient business analysis.

## Architecture
Source Data → Staging Tables → Dimension Tables → Fact Table → Reports

## Key Concepts Implemented
- Data Warehouse Design
- Star Schema Modeling
- Fact and Dimension Tables
- ETL (Extract, Transform, Load)
- Analytical Reporting Queries

## Files Description
- `01_staging_tables.sql` – Raw data staging tables
- `02_dimension_tables.sql` – Dimension tables
- `03_fact_table.sql` – Fact table design
- `04_etl_process.sql` – ETL logic
- `05_reporting_queries.sql` – Business analysis queries

## Tools Used
- MySQL
- MySQL Workbench

## Use Case
This project enables analysis such as:
- Total sales by product
- Sales by city
- Time-based sales trends

