-- Total revenue by month
SELECT strftime('%Y-%m', InvoiceDate) AS month,
       ROUND(SUM(TotalPrice), 2) AS revenue
FROM orders
GROUP BY month
ORDER BY month;

-- Top 10 best-selling products (by quantity)
SELECT Description, SUM(Quantity) AS total_units_sold
FROM orders
GROUP BY Description
ORDER BY total_units_sold DESC
LIMIT 10;

-- Revenue by country
SELECT Country, ROUND(SUM(TotalPrice), 2) AS revenue
FROM orders
GROUP BY Country
ORDER BY revenue DESC;

-- Top 10 customers by spend
SELECT CustomerID, ROUND(SUM(TotalPrice), 2) AS total_spent
FROM orders
GROUP BY CustomerID
ORDER BY total_spent DESC
LIMIT 10;