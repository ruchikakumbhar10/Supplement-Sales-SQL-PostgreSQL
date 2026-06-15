CREATE TABLE Supplement_Sales_Weekly_Expanded (
    sale_date DATE,
    product_name VARCHAR(50),
    category VARCHAR(30),
    units_sold INT,
    price DECIMAL(10,2),
    revenue DECIMAL(12,2),
    discount DECIMAL(5,2),
    units_returned INT,
    location VARCHAR(30),
    platform VARCHAR(30)
);

select * from Supplement_Sales_Weekly_Expanded 

-- Sales Trend Analysis

-- 1. Sales Trend Over Time
select sale_date, sum(revenue) as total_rv from Supplement_Sales_Weekly_Expanded
group by sale_date
order by total_rv desc;

--Product Performance Analysis

-- 2. Which product generates more revenue
select product_name, sum(revenue) as total_revenue from Supplement_Sales_Weekly_Expanded
group by product_name
order by total_revenue desc;

-- 3. Category wise total units sold
select category, sum(units_sold) as total_units_sold from Supplement_Sales_Weekly_Expanded
group by category
order by total_units_sold desc;

-- 4. Average Price per product
select avg(price) as avg_price, product_name from Supplement_Sales_Weekly_Expanded
group by product_name
order by avg_price;

-- 5. Which product generates more revenue on which platform?
select product_name, platform, sum(revenue) as total_revenue from Supplement_Sales_Weekly_Expanded
group by product_name, platform
order by total_revenue;

-- 6. Top 3 Best Performing Products
select product_name, sum(revenue) as total_revenue from Supplement_Sales_Weekly_Expanded
group by product_name
order by total_revenue desc
limit 3;

-- 7. If Revenue > 5K = Top Performing' or Revenue > 3K = 'Good' or Revenue > 1K = 'Can be Better' else 'Needs Attention' as Product summary.
select revenue,
case
when revenue > 5000 then 'Top Performing'
when revenue > 3000 then 'Good'
when revenue > 1000 then 'Can be Better'
else 'Needs Attention'
end as Product_Summary
from Supplement_Sales_Weekly_Expanded

-- 8. Total number of units returned per category
select category, sum(units_returned) as total_units_sold from Supplement_Sales_Weekly_Expanded
group by category
order by total_units_sold desc;

-- Regional Sales Analysis

-- 9.Which Location contributes more to revenue
select sum(revenue) as total_revenue, location from Supplement_Sales_Weekly_Expanded
group by location
order by total_revenue desc;

-- 10. Platform with more units returned
select platform, sum(units_returned) as total_units_returned from Supplement_Sales_Weekly_Expanded
group by platform
order by total_units_returned desc;










	