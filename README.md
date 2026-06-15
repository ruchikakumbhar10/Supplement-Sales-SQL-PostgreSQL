# Supplement-Sales-SQL-PostgreSQL
Supplement Sales Weekly Analysis

A SQL-based data analysis project exploring weekly supplement sales data across products, categories, platforms, and regions.


Dataset Overview

Table: Supplement_Sales_Weekly_Expanded

ColumnTypeDescriptionsale_dateDATEDate of the saleproduct_nameVARCHAR(50)Name of the supplement productcategoryVARCHAR(30)Product category (Protein, Vitamin, Omega, etc.)units_soldINTNumber of units soldpriceDECIMAL(10,2)Price per unitrevenueDECIMAL(12,2)Total revenue generateddiscountDECIMAL(5,2)Discount applied (as a decimal)units_returnedINTNumber of units returnedlocationVARCHAR(30)Country or region of saleplatformVARCHAR(30)Sales platform (Amazon, Walmart, etc.)

Total Rows: 4,384


Files

supplement-sales-analysis/
    Product_sales.sql                    -- DDL + all analysis queries
    Supplement_Sales_Weekly_Cleaned.csv  -- Raw dataset
    supplement_sales_insert.sql          -- INSERT statements for all 4,384 rows
    README.md                            -- Project documentation


Analysis Performed

Sales Trend Analysis


Query 1: Revenue by date to identify peak and low sales periods


Product Performance Analysis


Query 2: Total revenue per product to find top earners
Query 3: Category-wise total units sold
Query 4: Average price per product
Query 5: Revenue breakdown by product and platform
Query 6: Top 3 best performing products by revenue
Query 7: Product performance classification using CASE logic


Revenue RangeLabelAbove 5,000Top Performing3,001 to 5,000Good1,001 to 3,000Can be Better1,000 and belowNeeds Attention


Query 8: Units returned per category


Regional and Platform Analysis


Query 9: Location-wise revenue contribution
Query 10: Platform with the highest return volume



How to Run


Set up a PostgreSQL database (or any standard SQL database)
Run the CREATE TABLE statement from Product_sales.sql
Load data using supplement_sales_insert.sql
Execute any of the analysis queries from Product_sales.sql



Key SQL Concepts Used


GROUP BY and aggregate functions (SUM, AVG)
ORDER BY with DESC for ranking
LIMIT for top-N analysis
CASE WHEN for conditional classification
Multi-column grouping for cross-dimensional analysis



Tools Used


PostgreSQL
Python (pandas) for data cleaning and INSERT generation



Author

Ruchika Kumbhar
BCA Graduate | Data Analytics Enthusiast
