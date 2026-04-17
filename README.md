# Retail SQL Analysis Project

## Overview

This project analyzes a real-world retail transaction dataset using SQL to uncover key business insights. The goal was to transform raw transactional data into clear, actionable information about revenue, customer behavior, and product performance.

---

## Objectives

* Identify top-performing products and customers
* Analyze revenue trends over time
* Understand geographic sales distribution
* Calculate key business metrics such as average order value

---

## Tools & Skills Used

* SQL (aggregation, filtering, grouping, subqueries)
* Data Analysis & Business Insight Generation
* Data Cleaning Techniques
* SQLite (execution environment)
* Git & GitHub (version control)

---

## Key Insights

### Average Order Value

* Calculated the average value per transaction to understand customer spending behavior
* Helps businesses optimize pricing and promotions

---

### Revenue by Country

* Identified which countries generate the most revenue
* Useful for targeting high-performing markets

---

### Top Customers (Highest Spenders)

* Found the highest-value customers based on total spend
* Can support customer retention and loyalty strategies

---

### Top Products by Revenue

* Highlighted best-selling products based on total revenue
* Useful for inventory and marketing decisions

---

### Monthly Revenue Trends

* Analyzed how revenue changes over time
* Helps identify seasonality and growth patterns

---

### Orders by Country

* Measured activity levels by country
* Helps understand where demand is strongest

---

## Project Structure

```text
retail-sql-analysis/
├── queries.sql
├── README.md
├── data/
│   └── Online_Retail.csv
├── images/
│   ├── avg_order_value.png
│   ├── monthly_revenue.png
│   ├── orders_by_country.png
│   ├── revenue_by_country.png
│   ├── top_customers.png
│   └── top_products.png
```

---

## Example Query

```sql
SELECT
    customerid,
    ROUND(SUM(quantity * unitprice), 2) AS total_spent
FROM retail
WHERE quantity > 0
AND customerid IS NOT NULL
GROUP BY customerid
ORDER BY total_spent DESC
LIMIT 10;
```

---

## Visual Results

### Monthly Revenue Trend

![Monthly Revenue](images/monthly_revenue.png)

### Revenue by Country

![Revenue by Country](images/revenue_by_country.png)

### Top Customers

![Top Customers](images/top_customers.png)

### Top Products

![Top Products](images/top_products.png)

---

## Dataset

This project uses the Online Retail dataset sourced from Kaggle:

https://www.kaggle.com/datasets/tunguz/online-retail

### Dataset Description

* Contains transactional data for a UK-based online retail company
* Covers purchases made between December 2010 and December 2011
* Includes customer behavior, product details, and sales data

### Key Columns

* InvoiceNo – Unique transaction ID
* StockCode – Product code
* Description – Product name
* Quantity – Number of items purchased
* InvoiceDate – Date and time of purchase
* UnitPrice – Price per item
* CustomerID – Unique customer identifier
* Country – Customer location

---

## What I Learned

* How to write efficient SQL queries for real-world datasets
* How to extract meaningful insights from raw data
* How to structure and present a data project professionally
* The importance of clean, organized project documentation

---

## Future Improvements

* Connect SQL queries to a Python pipeline (pandas + visualization)
* Build an interactive dashboard (Tableau or Power BI)
* Automate reporting workflows

---

## Author

Victor Martinez
Aspiring Data Analyst | SQL | Python | Excel
