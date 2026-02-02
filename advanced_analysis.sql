SELECT 
    DATE_FORMAT(order_date, '%Y-%m') AS month,
    ROUND(SUM(sales), 2) AS monthly_sales
FROM superstore_sales
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY month;

SELECT *
FROM (
    SELECT 
        category,
        product_name,
        ROUND(SUM(sales), 2) AS revenue,
        RANK() OVER (PARTITION BY category ORDER BY SUM(sales) DESC) AS rank_in_category
    FROM superstore_sales
    GROUP BY category, product_name
) ranked_products
WHERE rank_in_category <= 5;

SELECT
    customer_name,
    ROUND(SUM(sales), 2) AS total_spent,
    CASE
        WHEN SUM(sales) >= 5000 THEN 'High Value'
        WHEN SUM(sales) >= 2000 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS customer_segment
FROM superstore_sales
GROUP BY customer_name;