SELECT COUNT(*) AS total_orders
FROM superstore_sales;

SELECT 
    MIN(order_date) AS first_order,
    MAX(order_date) AS last_order
FROM superstore_sales;

SELECT
    SUM(order_id IS NULL) AS null_order_id,
    SUM(customer_id IS NULL) AS null_customer_id,
    SUM(sales IS NULL) AS null_sales
FROM superstore_sales;