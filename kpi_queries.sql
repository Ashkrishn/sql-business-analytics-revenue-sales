SELECT 
    ROUND(SUM(sales), 2) AS total_revenue
FROM superstore_sales;

SELECT 
    YEAR(order_date) AS year,
    ROUND(SUM(sales), 2) AS revenue
FROM superstore_sales
GROUP BY YEAR(order_date)
ORDER BY year;

SELECT 
    customer_name,
    ROUND(SUM(sales), 2) AS revenue
FROM superstore_sales
GROUP BY customer_name
ORDER BY revenue DESC
LIMIT 10;

SELECT 
    category,
    ROUND(SUM(sales), 2) AS revenue
FROM superstore_sales
GROUP BY category
ORDER BY revenue DESC;