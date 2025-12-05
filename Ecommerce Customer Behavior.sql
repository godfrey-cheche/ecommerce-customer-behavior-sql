-- Tells mysql which database/schema your queries should run againts --
USE ecommerce;
-- list all the tables are inside the currently selected database -- 
SHOW TABLES;

-- SELECT tells SQL what data you want to see and from where -- 
-- FROM tells SQL which table the data should come from -- 
-- LIMIT restricts the number of results 
SELECT *
FROM customer_behavior
LIMIT 10;

-- ORDER BY sort rows in ascending (ASC) or descending (DESC) order -- 
SELECT *
FROM customer_behavior
ORDER BY Total_Amount DESC
LIMIT 10;
-- Selecting specific columns --
SELECT Order_ID, Customer_ID, Total_Amount, City, Date
FROM customer_behavior;

-- Filter by City -- 
SELECT *
FROM customer_behavior
WHERE City = 'Istanbul';

-- Total Revenue -- 
SELECT SUM(Total_Amount) AS total_revenue
FROM customer_behavior;

-- Average order value (AOV)

SELECT AVG(Total_Amount) AS avg_order_value
FROM customer_behavior;

-- Sales by city -- 

SELECT City, SUM(Total_Amount) AS total_sales
FROM customer_behavior
GROUP BY City
ORDER BY total_sales DESC;

-- Average customer age -- 
SELECT AVG(Age) AS avg_age
FROM customer_behavior;
-- ANALYSIS BY GENDER --

-- Average age for each gender -- 
SELECT 
    Gender,
    AVG(Age) AS avg_age
FROM customer_behavior
GROUP BY Gender;

-- Total Revenue by Gender -- 

SELECT Gender, SUM(Total_Amount) AS total_revenue
FROM customer_behavior
GROUP BY Gender
ORDER BY total_revenue DESC;

-- Average Order Value (AOV) by Gender

SELECT Gender, AVG(Total_Amount) AS avg_order_value
FROM customer_behavior
GROUP BY Gender;

-- Number of Orders by Gender -- 
SELECT Gender, COUNT(Order_ID) AS number_of_orders
FROM customer_behavior
GROUP BY Gender;

-- Most Purchased Product Category by Each Gender -- 

SELECT Gender, Product_Category, COUNT(*) AS purchases
FROM customer_behavior
GROUP BY Gender, Product_Category
ORDER BY Gender, purchases DESC;

-- Average Discount Used by Each Gender -- 

SELECT Gender, AVG(Discount_Amount) AS avg_discount
FROM customer_behavior
GROUP BY Gender;

-- Average Delivery Time by Gender -- 

SELECT Gender, AVG(Delivery_Time_Days) AS avg_delivery_time
FROM customer_behavior
GROUP BY Gender;

-- Customer Rating by Gender -- 

SELECT Gender, AVG(Customer_Rating) AS avg_rating
FROM customer_behavior
GROUP BY Gender;

-- Device Type Preference by Gender -- 
SELECT Gender, Device_Type, COUNT(*) AS count
FROM customer_behavior
GROUP BY Gender, Device_Type
ORDER BY Gender, count DESC;

-- Payment Method Preference by Gender -- 

SELECT Gender, Payment_Method, COUNT(*) AS usage_count
FROM customer_behavior
GROUP BY Gender, Payment_Method
ORDER BY Gender, usage_count DESC;

-- Engagement: Average Session Duration by Gender -- 
SELECT Gender, AVG(Session_Duration_Minutes) AS avg_session_duration
FROM customer_behavior
GROUP BY Gender;

-- Average Pages Viewed by Gender -- 

SELECT Gender, AVG(Pages_Viewed) AS avg_pages_viewed
FROM customer_behavior
GROUP BY Gender;

-- Returning vs New Customers by Gender -- 

SELECT Gender, Is_Returning_Customer, COUNT(*) AS count
FROM customer_behavior
GROUP BY Gender, Is_Returning_Customer;

-- Customer Distribution by City -- 

SELECT City, COUNT(*) AS total_customers
FROM customer_behavior
GROUP BY City
ORDER BY total_customers DESC;

-- Total Revenue by City -- 

SELECT City, SUM(Total_Amount) AS total_revenue
FROM customer_behavior
GROUP BY City
ORDER BY total_revenue DESC;

-- Average Order Value (AOV) by City -- 

SELECT City, AVG(Total_Amount) AS avg_order_value
FROM customer_behavior
GROUP BY City
ORDER BY avg_order_value DESC;

-- Top Product Categories by City -- 

SELECT City, Product_Category, COUNT(*) AS total_orders
FROM customer_behavior
GROUP BY City, Product_Category
ORDER BY City, total_orders DESC;

-- Average Discount Amount by City -- 

SELECT City, AVG(Discount_Amount) AS avg_discount
FROM customer_behavior
GROUP BY City
ORDER BY avg_discount DESC;

-- Delivery Speed by City -- 

SELECT City, AVG(Delivery_Time_Days) AS avg_delivery_time
FROM customer_behavior
GROUP BY City;

-- Customer Satisfaction (Rating) by City 

SELECT City, AVG(Customer_Rating) AS avg_rating
FROM customer_behavior
GROUP BY City
ORDER BY avg_rating DESC;

-- Returning Customer % by City -- 

SELECT City,
       AVG(CASE WHEN Is_Returning_Customer = 'TRUE' THEN 1 ELSE 0 END) * 100 
       AS returning_customer_percentage
FROM customer_behavior
GROUP BY City;

-- UX ANALYTICS QUERIES -- 

-- Average Session Duration -- 

SELECT Device_Type, AVG(Session_Duration_Minutes) AS avg_session_length
FROM customer_behavior
GROUP BY Device_Type;

-- Pages Viewed by Gender -- 

SELECT Gender, AVG(Pages_Viewed) AS avg_pages_viewed
FROM customer_behavior
GROUP BY Gender;

-- Session Duration by Device -- 

SELECT City, AVG(Session_Duration_Minutes) AS avg_session
FROM customer_behavior
GROUP BY City
ORDER BY avg_session DESC;

-- Customer Satisfaction by Gender & City -- 

SELECT City,Gender, AVG(Customer_Rating) AS avg_rating
FROM customer_behavior
GROUP BY City,Gender;










































