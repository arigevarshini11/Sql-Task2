use jfs52;

SELECT name, city
FROM customers;

SELECT name
FROM medicines
WHERE category IN ('Syrup', 'Injection');

SELECT *
FROM orders
WHERE total_amount > 500;

SELECT phone
FROM customers
WHERE city = 'Mumbai';

SELECT COUNT(*) AS upi_orders
FROM orders
WHERE payment_mode = 'UPI';

SELECT COUNT(*) AS medicine_count
FROM medicines m
JOIN suppliers s
ON m.supplier_id = s.supplier_id
WHERE s.supplier_name = 'Apollo Distributors';

SELECT c.name,
       o.order_date,
       o.total_amount
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id;

SELECT payment_mode,
       SUM(total_amount) AS total_revenue
FROM orders
GROUP BY payment_mode;

SELECT m.name,
       SUM(oi.quantity) AS total_quantity_sold
FROM medicines m
JOIN order_items oi
ON m.medicine_id = oi.medicine_id
GROUP BY m.medicine_id, m.name
ORDER BY total_quantity_sold DESC
LIMIT 1;

SELECT c.name,
       SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name
HAVING SUM(o.total_amount) > 1000;

SELECT m.name AS medicine_name,
       m.stock_quantity,
       s.supplier_name
FROM medicines m
JOIN suppliers s
ON m.supplier_id = s.supplier_id
WHERE m.stock_quantity < 50;