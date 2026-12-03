--1
SELECT ROUND(AVG(delivery_fee),2)
FROM orders;
--2
SELECT COUNT(name)
FROM customers
WHERE phone is NULL;
--3
SELECT cuisine,COUNT(restaurant_id)
FROM restaurants
GROUP BY cuisine;
--4
SELECT COUNT(order_id)
FROM orders
WHERE driver_id is NULL;
--5
SELECT restaurant_id,COUNT(order_id) AS order_items
FROM orders
GROUP BY restaurant_id;
HAVING order_items > 0
ORDER BY order_items DESC
LIMIT 1;
