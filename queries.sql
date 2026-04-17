-- Retail SQL Analysis Project


-- 1. Revenue by Country
SELECT 
    country,
    ROUND(SUM(quantity * unitprice), 2) AS revenue
FROM retail
WHERE quantity > 0
AND customerid IS NOT NULL
GROUP BY country
ORDER BY revenue DESC;


-- 2. Orders by Country (Activity)
SELECT 
    country, 
    COUNT(DISTINCT invoiceno) AS total_orders
FROM retail
WHERE quantity > 0
AND customerid IS NOT NULL
GROUP BY country
ORDER BY total_orders DESC;


-- 3. Top 10 Customers (Highest Spenders)
SELECT 
    customerid,
    ROUND(SUM(quantity * unitprice), 2) AS total_spent
FROM retail
WHERE quantity > 0
AND customerid IS NOT NULL
GROUP BY customerid
ORDER BY total_spent DESC
LIMIT 10;


-- 4. Top 10 Products by Revenue
SELECT 
    description,
    ROUND(SUM(quantity * unitprice), 2) AS revenue
FROM retail
WHERE quantity > 0
AND description IS NOT NULL
GROUP BY description
ORDER BY revenue DESC
LIMIT 10;


-- 5. Monthly Revenue Trend
SELECT 
    SUBSTR(invoicedate, 1, 7) AS month,
    ROUND(SUM(quantity * unitprice), 2) AS revenue
FROM retail
WHERE quantity > 0
GROUP BY month
ORDER BY month;


-- 6. Average Order Value (Advanced - Subquery)
SELECT 
    ROUND(AVG(order_total), 2) AS avg_order_value
FROM (
    SELECT 
        invoiceno, 
        SUM(quantity * unitprice) AS order_total
    FROM retail
    WHERE quantity > 0
    AND customerid IS NOT NULL
    GROUP BY invoiceno
);