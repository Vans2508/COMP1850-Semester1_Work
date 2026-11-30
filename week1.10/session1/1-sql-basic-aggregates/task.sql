--1
SELECT COUNT(name) FROM restaurants;

--2
SELECT MAX(price), name FROM menu_items;
SELECT MIN(price), name FROM menu_items;

--3
SELECT ROUND(AVG(rating), 2) AS avg_price FROM reviews;

--4
SELECT COUNT(name) FROM menu_items WHERE is_vegetarian = 1;

--5
SELECT SUM(delivery_fee) From orders;

--6
SELECT COUNT(order_id) FROM orders WHERE order_time LIKE '2026-11%';

--7
SELECT COUNT(*) from customers;
SELECT COUNT(phone) FROM customers; --since phone no.s are optional not every customer will have one stored

--8