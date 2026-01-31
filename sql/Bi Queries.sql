SELECT 
  ROUND(SUM(payment_value), 2) AS total_revenue
FROM payments;
SELECT 
  COUNT(DISTINCT order_id) AS total_orders
FROM orders;
SELECT
  DATE(order_purchase_timestamp) AS order_date,
  COUNT(order_id) AS orders_count
FROM orders
GROUP BY 1
ORDER BY 1;

SELECT
  ROUND(
    SUM(payment_value) / COUNT(DISTINCT order_id), 
    2
  ) AS average_order_value
FROM payments;
WITH monthly_revenue AS (
  SELECT
    DATE_TRUNC('month', o.order_purchase_timestamp) AS month,
    SUM(p.payment_value) AS revenue
  FROM orders o
  JOIN payments p ON o.order_id = p.order_id
  GROUP BY 1
)
SELECT
  month,
  revenue
FROM monthly_revenue
ORDER BY month;
SELECT
  o.customer_id,
  ROUND(SUM(p.payment_value), 2) AS total_spent
FROM orders o
JOIN payments p ON o.order_id = p.order_id
GROUP BY o.customer_id
ORDER BY total_spent DESC
LIMIT 5;
SELECT
  payment_type,
  COUNT(*) AS count
FROM payments
GROUP BY payment_type
ORDER BY count DESC;



