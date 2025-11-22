-- ============================
--  SELECT QUERIES - CORAL STORE
-- ============================

-- 1) Clientes ordenados alfabeticamente
SELECT id, name, email, phone
FROM customers
ORDER BY name ASC;

-- 2) Últimos três pedidos com nome do cliente
SELECT o.id AS order_id, c.name AS customer_name, o.total, o.date
FROM orders o
JOIN customers c ON c.id = o.customer_id
ORDER BY o.date DESC
LIMIT 3;

-- 3) Livros entre R$40 e R$80 ordenados por preço
SELECT id, name, price
FROM products
WHERE price BETWEEN 40.00 AND 80.00
ORDER BY price ASC;

-- 4) Livros mais vendidos
SELECT p.id, p.name, SUM(op.quantity) AS total_vendido
FROM products p
JOIN orders_products op ON op.product_id = p.id
GROUP BY p.id, p.name
ORDER BY total_vendido DESC;

-- 5) Consultar pedidos da cliente Ana Clara
SELECT o.id AS order_id, o.date, o.total
FROM orders o
JOIN customers c ON c.id = o.customer_id
WHERE c.name = 'Ana Clara'
ORDER BY o.date;
