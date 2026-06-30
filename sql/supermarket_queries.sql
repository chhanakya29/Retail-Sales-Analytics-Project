-- create database supermarket;
-- show databases;

--  use supermarket;
-- CREATE TABLE orders (
--     row_id INT,
--     order_id VARCHAR(20),
--     order_date VARCHAR(20),
--     ship_date VARCHAR(20),
--     ship_mode VARCHAR(50),
--     customer_id VARCHAR(20),
--     customer_name VARCHAR(100),
--     segment VARCHAR(50),
--     country VARCHAR(50),
--     city VARCHAR(100),
--     state VARCHAR(100),
--     postal_code INT,
--     region VARCHAR(50),
--     product_id VARCHAR(30),
--     category VARCHAR(50),
--     sub_category VARCHAR(50),
--     product_name VARCHAR(255),
--     sales DECIMAL(10,2),
--     quantity INT,
--     discount DECIMAL(4,2),
--     profit DECIMAL(10,4)
-- ); 

-- Level 1: Basic Queries

-- select * from orders limit 25;

-- select count(*) as Total_orders from orders;

-- select city,sum(sales) from orders group by city;

-- select sum(sales) as totalsales ,sum(profit) as totalprofit,avg(sales) as averagesales from orders; 

-- select max(sales) as highest_sale ,min(sales) from orders;

-- SELECT COUNT(DISTINCT customer_id) AS Total_Customers FROM orders;

-- SELECT COUNT(DISTINCT product_id) AS Total_Products FROM orders;

-- Level 2: Business Analysis

--   select category,sum(sales) as total_sales,sum(profit) as total_profit from orders group by category order by total_sales desc;

-- select sub_category,sum(sales) as total_sales,sum(profit) as total_profit from orders group by sub_category order by total_sales desc;

-- select region,sum(sales) as total_sales,sum(profit) as total_profit from orders group by region order by total_sales desc;

-- select state,sum(sales) as total_sales,sum(profit) as total_profit from orders group by state order by total_sales desc limit  10;

-- select state,sum(sales) as total_sales,sum(profit) as total_profit from orders group by state order by total_sales asc limit  10;

-- Level 3: Customer Analysis

-- select distinct customer_name,sum(sales) as total_sales,sum(profit) as total_profit from orders group by customer_name order by total_profit desc limit  10;

-- select segment,count(distinct customer_id) as no_customers from orders group by segment ;

-- select segment,sum(sales) as sales from orders group by segment ;

 -- select segment,sum(profit) as profit from orders group by segment ;
 
 -- Level 4: Product Analysis
 
 -- select product_name ,sum(sales) as total_sale from orders group by product_name order by total_sale desc limit 10;
 
  -- select product_name ,sum(profit) as total_profit from orders group by product_name order by total_profit desc limit 10;
  
 --  select product_name,sum(quantity) as total_purchased from orders group by product_name order by total_purchased desc limit 10;
  
  -- select sub_category,sum(quantity) as total_purchased from orders group by sub_category order by total_purchased desc limit 10;
  
  -- select product_name,profit from orders where profit =0;
  
  --  select sub_category,avg(discount) as avergae_given from orders group by sub_category limit 10;
  
  -- Level 5: Shipping Analysis
  
 --  select ship_mode,count(distinct order_id) as no_of_orders from orders group by ship_mode;
  
   -- select ship_mode,sum(sales) as sales from orders group by ship_mode order by sales desc;
   
    --  select ship_mode,sum(profit) as profit from orders group by ship_mode order by profit desc;
    
--     Level 6: Advanced SQL
    
-- SELECT product_name, SUM(sales) AS Total_Sales, RANK() OVER (ORDER BY SUM(sales) DESC) AS Sales_Rank FROM orders GROUP BY product_name;

-- SELECT product_name, SUM(sales) AS Total_Sales, dense_rank() OVER (ORDER BY SUM(sales) DESC) AS Sales_Rank FROM orders GROUP BY product_name;

-- select distinct customer_name ,sum(sales) as sales ,row_number() over (order by sum(sales) desc ) as ranks from orders group by customer_name;

-- select order_date,sales,sum(sales) over (order by order_date) as runnig from orders ;

-- SELECT category, SUM(sales) AS Total_Sales,SUM(profit) AS Total_Profit,ROUND(SUM(profit)*100/SUM(sales),2)  AS Profit_Margin FROM orders
-- GROUP BY category;

-- CREATE VIEW sales_summary AS
-- SELECT category,
-- SUM(sales) AS Total_Sales,
-- SUM(profit) AS Total_Profit
-- FROM orders
-- GROUP BY category;

-- select * from sales_summary;