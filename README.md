
# E-Commerce Customer Behavior Analysis (MySQL)

## Project Overview

This project analyzes an e-commerce customer behavior dataset using **MySQL** to uncover insights across **revenue performance, customer demographics, geographic trends, and user experience (UX) behavior**. The objective is to demonstrate structured SQL querying, analytical thinking, and business insight generation suitable for real-world analytics roles.

The analysis focuses on how **gender, city, device type, and customer status** influence purchasing behavior, engagement, and satisfaction.

## Dataset Description

**Database:** `ecommerce`
**Primary Table:** `customer_behavior`

### Key Columns

* Order_ID – Unique order identifier
* Customer_ID – Unique customer identifier
* Date – Order date
* Age – Customer age
* Gender – Customer gender
* City – Customer city
* Product_Category – Purchased product category
* Unit_Price – Price per unit
* Quantity – Number of units purchased
* Discount_Amount – Discount applied
* Total_Amount – Final transaction value
* Payment_Method – Payment type used
* Device_Type – Device used to place the order
* Session_Duration_Minutes – Session length
* Pages_Viewed – Pages viewed per session
* Is_Returning_Customer – New vs returning customer flag
* Delivery_Time_Days – Delivery duration
* Customer_Rating – Post-purchase satisfaction score

## Analytical Objectives

The SQL analysis is structured around four core business questions:

1. **Revenue & Sales Performance**

   * Total revenue
   * Average Order Value (AOV)
   * Revenue by city and gender
   * Top-performing locations and segments

2. **Customer Demographics & Behavior**

   * Age distribution by gender
   * Order volume by gender
   * Returning vs new customer analysis
   * Discount sensitivity across segments

3. **Geographic & Market Insights**

   * Customer concentration by city
   * City-level revenue and AOV
   * Product category preferences by location
   * Delivery performance by city

4. **UX & Engagement Analytics**

   * Session duration by device and city
   * Pages viewed by gender
   * Device and payment method preferences
   * Customer satisfaction by gender and city

## SQL
* Database and schema selection (`USE`, `SHOW TABLES`)
* Data exploration with `SELECT`, `LIMIT`, and `ORDER BY`
* Aggregations using `SUM`, `AVG`, `COUNT`
* Grouped analysis with `GROUP BY`
* Conditional logic using `CASE WHEN`
* Business metric calculation (AOV, retention %, satisfaction scores)
* Analytical query organization using comments and sections

## Example Metrics Generated

* **Total Revenue & AOV**
* **Revenue by City and Gender**
* **Most Purchased Product Categories**
* **Returning Customer Percentage**
* **Average Session Duration & Pages Viewed**
* **Customer Satisfaction Scores**

---

## Project Structure

```
/ecommerce-sql-analysis
│── README.md
│── sql/
│   └── ecommerce_customer_behavior_analysis.sql
│── results/
│   └── exported_query_results.csv (optional)
│── data/
│   └── ecommerce_customer_behavior_dataset.xlsx (optional)
```

---

## Business Value

This analysis enables stakeholders to:

* Identify **high-value customer segments**
* Understand **regional performance differences**
* Optimize **UX and device experiences**
* Improve **retention and satisfaction strategies**
* Support **data-driven marketing and product decisions**







