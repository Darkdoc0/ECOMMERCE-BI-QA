SELECT COUNT(*) AS null_customers
FROM customers
WHERE customer_id IS NULL;
SELECT order_id, COUNT(*)
FROM orders
GROUP BY order_id
HAVING COUNT(*) > 1;
SELECT *
FROM payments
WHERE payment_value < 0;
