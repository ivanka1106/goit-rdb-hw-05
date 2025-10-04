use mydb;

-- 1
SELECT * ,
(SELECT customer_id FROM orders as o WHERE od.order_id = o.id) as customer_id_new
FROM order_details as od
;

-- 2
SELECT od.* 
FROM order_details as od
WHERE order_id IN (SELECT id FROM orders AS o WHERE o.shipper_id = 3)
;

-- 3 
SELECT order_id,
AVG(quantity)
FROM 
(SELECT * FROM order_details WHERE quantity > 10) as temp
GROUP BY order_id
;

-- 4
select @@version;

WITH temp1 AS(
SELECT * FROM order_details WHERE quantity > 10)
SELECT order_id,
AVG(quantity) AS avg_quantity
FROM temp1
GROUP BY order_id;

-- 5

DROP FUNCTION IF EXISTS divide_float;
DELIMITER //
CREATE FUNCTION divide_float (
numb_1 FLOAT,
numb_2 FLOAT
)
RETURNS FLOAT
DETERMINIStic
NO SQL

BEGIN
DECLARE result float;
SET result = numb_1 / numb_2;

RETURN result;
END

//

DELIMITER ;

SELECT order_id,
quantity,
divide_float (quantity, 10.0) as quantity_divide_10
FROM order_details;

