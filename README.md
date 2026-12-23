# Sales Data Analysis using SQL

## Project Overview
This project focuses on analyzing sales data using PostgreSQL. The objective is to clean, validate, and analyze sales records to identify business insights and understand sales performance.

## Tools Used
- PostgreSQL
- pgAdmin 4
- SQL

## Dataset Description
The dataset contains 15 sales records with the following columns:

- Order ID
- Order Date
- Employee
- City
- Product
- Category
- Quantity
- Unit Price
- Revenue
- Payment

## Data Cleaning
- Checked missing values.
- Checked duplicate records.
- Validated revenue using Quantity × Unit Price.
- Removed unwanted spaces using TRIM().
- Created a cleaned table.
- Added a Primary Key to Order ID.

One payment value remains missing because the original information was unavailable.

## SQL Concepts Used
- SELECT, WHERE, ORDER BY
- Aggregate Functions
- GROUP BY and HAVING
- CASE Statements
- Subqueries and CTEs
- Window Functions (RANK, DENSE_RANK, ROW_NUMBER)
- Views
- Indexes
- Date Functions

## Business Analysis
- Overall sales performance
- City-wise sales analysis
- Product-wise sales analysis
- Employee performance
- Category-wise sales analysis
- Payment method analysis
- Monthly sales trends
- Top 3 revenue-generating products
- Above-average sales orders

## Project Conclusion
This project demonstrates practical SQL skills in data cleaning, data validation, business analysis, and extracting meaningful insights from sales data.


