-- 1. Pedidos sin cliente válido
SELECT o.order_id, o.customer_id
FROM orders o
LEFT JOIN customers c
    ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL;

-- 2. Pagos duplicados
SELECT order_id, COUNT(*) AS cantidad_pagos
FROM payments
GROUP BY order_id
HAVING COUNT(*) > 1;

-- 3. Inconsistencias de fecha
SELECT o.order_id, o.order_date, c.created_at
FROM orders o
INNER JOIN customers c
    ON o.customer_id = c.customer_id
WHERE o.order_date < c.created_at;

-- 4. Diferencias de total
SELECT o.order_id,
       o.total_amount,
       SUM(od.quantity * od.unit_price) AS calculated_total
FROM orders o
INNER JOIN order_details od
    ON o.order_id = od.order_id
GROUP BY o.order_id, o.total_amount
HAVING o.total_amount <> SUM(od.quantity * od.unit_price);
