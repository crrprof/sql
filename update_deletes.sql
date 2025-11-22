-- ============================
--  UPDATES E DELETES - CORAL STORE
-- ============================

-- UPDATES --------------------

-- 1) Atualizar telefone da Ana Clara
UPDATE customers
SET phone = '11988887777'
WHERE email = 'ana.clara@example.com';

-- 2) Dar 10% de desconto em livros acima de R$80
UPDATE products
SET price = price * 0.90
WHERE price > 80.00;

-- 3) Corrigir total do pedido 5
UPDATE orders
SET total = 59.80
WHERE id = 5;

-- DELETES --------------------

-- 1) Remover item específico de um pedido
DELETE FROM orders_products
WHERE order_id = 5 AND product_id = 6;

-- 2) Remover pedido cancelado
DELETE FROM orders
WHERE id = 5;

-- 3) Remover cliente sem pedidos
DELETE FROM customers
WHERE id = 4
AND NOT EXISTS (
    SELECT 1 FROM orders o
    WHERE o.customer_id = customers.id
);
