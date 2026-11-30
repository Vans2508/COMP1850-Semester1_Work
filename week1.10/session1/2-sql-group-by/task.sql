--1
SELECT COUNT(*),cuisine FROM restaurants GROUP BY cuisine;
--2
SELECT resturants_id, COUNT(*) FROM menu_items GROUP BY restaurant_id;
--3
SELECT AVG(price), restaurant_id FROM menu_items GROUP BY restaurant_id;
--4
SELECT restaurant_id, COUNT(*) AS menu_item_count
FROM menu_items
GROUP BY restaurant_id
HAVING COUNT(*) = (
    SELECT MAX(menu_count)
    FROM (
        SELECT COUNT(*) AS menu_count
        FROM menu_items
        GROUP BY restaurant_id
    ) AS counts
);
--5
SELECT COUNT(order_id), status FROM orders GROUP BY status;
--6
SELECT COUNT(order_id), driver_id FROM orders GROUP BY order_id LIMIT 5;
--7
SELECT restaurant_id, COUNT(*), COUNT(driver_id) FROM orders GROUP BY restaurant_id;
--8
SELECT cuisine, name, COUNT(*) FROM restaurants GROUP BY cuisine;