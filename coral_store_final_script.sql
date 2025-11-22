-- ===========================================================
--  CORAL STORE - SCRIPT SQL COMPLETO (DDL + DML)
--  Banco de Dados Acadêmico - E-commerce Coral Store
-- ===========================================================

-- =========================================
--  CRIAÇÃO DO BANCO DE DADOS (OPCIONAL)
-- =========================================
CREATE DATABASE IF NOT EXISTS coral_store;
USE coral_store;

-- =========================================
--  CRIAÇÃO DAS TABELAS (CREATE TABLES)
-- =========================================

DROP TABLE IF EXISTS orders_products;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    phone VARCHAR(50),
    address VARCHAR(255)
);

CREATE TABLE products (
    id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description VARCHAR(255),
    price DECIMAL(10,2) NOT NULL,
    page_qty INT,
    isbn VARCHAR(20)
);

CREATE TABLE orders (
    id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    total DECIMAL(10,2) NOT NULL,
    date DATE NOT NULL,

    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE orders_products (
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,

    PRIMARY KEY (order_id, product_id),

    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

-- =========================================
--  INSERÇÃO DE DADOS (INSERTS)
-- =========================================

-- TABELA: customers
INSERT INTO customers (id, name, email, password, phone, address) VALUES
(1, 'Ana Clara',  'ana.clara@example.com',  'senha123', '11999990001', 'Rua das Marés, 101 - Bairro Coral'),
(2, 'Bruno Souza','bruno.souza@example.com','senha123', '11999990002', 'Av. Atlântica, 200 - Bairro Oceano'),
(3, 'Carla Mendes','carla.mendes@example.com','senha123','11999990003', 'Rua das Conchas, 45 - Centro'),
(4, 'Diego Lima', 'diego.lima@example.com', 'senha123', '11999990004', 'Rua do Farol, 300 - Bairro Porto');

-- TABELA: products
INSERT INTO products (id, name, description, price, page_qty, isbn) VALUES
(1, 'Mar de Coral', 'Romance ambientado em uma pequena cidade litorânea.',           49.90, 320, '978-65-0001-000-1'),
(2, 'Som das Marés', 'Coletânea de contos sobre histórias à beira-mar.',              39.90, 250, '978-65-0001-000-2'),
(3, 'Oceano em Chamas', 'Suspense policial que se passa em um porto movimentado.',    59.90, 410, '978-65-0001-000-3'),
(4, 'Guia de Flores Costeiras', 'Livro ilustrado sobre espécies de flores litorâneas.',79.90, 190, '978-65-0001-000-4'),
(5, 'SQL para Iniciantes', 'Introdução prática à linguagem SQL.',                     99.90, 420, '978-65-0001-000-5'),
(6, 'Contos da Livraria Coral', 'Histórias curtas que se passam dentro da Coral Store.',29.90, 180,'978-65-0001-000-6');

-- TABELA: orders
INSERT INTO orders (id, customer_id, total, date) VALUES
(1, 1, 109.70, '2025-11-01'), -- Ana: 1x Mar de Coral (49.90) + 2x Contos (29.90)
(2, 2,  99.80, '2025-11-02'), -- Bruno: 1x Som das Marés (39.90) + 1x Oceano em Chamas (59.90)
(3, 1,  99.90, '2025-11-05'), -- Ana: 1x SQL para Iniciantes (99.90)
(4, 3, 119.80, '2025-11-06'), -- Carla: 1x Guia (79.90) + 1x Som das Marés (39.90)
(5, 4,  89.70, '2025-11-07'); -- Diego: 3x Contos (29.90)

-- TABELA: orders_products
INSERT INTO orders_products (order_id, product_id, quantity) VALUES
-- Pedido 1 (Ana)
(1, 1, 1),  -- 1x Mar de Coral
(1, 6, 2),  -- 2x Contos da Livraria Coral
-- Pedido 2 (Bruno)
(2, 2, 1),  -- 1x Som das Marés
(2, 3, 1),  -- 1x Oceano em Chamas
-- Pedido 3 (Ana)
(3, 5, 1),  -- 1x SQL para Iniciantes
-- Pedido 4 (Carla)
(4, 4, 1),  -- 1x Guia de Flores Costeiras
(4, 2, 1),  -- 1x Som das Marés
-- Pedido 5 (Diego)
(5, 6, 3);  -- 3x Contos da Livraria Coral

-- ===========================================================
--  CONSULTAS (SELECTs)
-- ===========================================================

-- 1) Listar todos os clientes em ordem alfabética
SELECT
    id,
    name,
    email,
    phone
FROM customers
ORDER BY name ASC;

-- 2) Listar os 3 pedidos mais recentes com nome do cliente e total
SELECT
    o.id   AS order_id,
    c.name AS customer_name,
    o.total,
    o.date
FROM orders o
JOIN customers c ON c.id = o.customer_id
ORDER BY o.date DESC
LIMIT 3;

-- 3) Listar livros com preço entre 40 e 80 reais, ordenados por preço
SELECT
    id,
    name,
    price,
    page_qty
FROM products
WHERE price BETWEEN 40.00 AND 80.00
ORDER BY price ASC;

-- 4) Livros mais vendidos (somando quantities)
SELECT
    p.id,
    p.name,
    SUM(op.quantity) AS total_vendido
FROM products p
JOIN orders_products op ON op.product_id = p.id
GROUP BY p.id, p.name
ORDER BY total_vendido DESC;

-- 5) Todos os pedidos da cliente "Ana Clara"
SELECT
    o.id   AS order_id,
    o.date,
    o.total
FROM orders o
JOIN customers c ON c.id = o.customer_id
WHERE c.name = 'Ana Clara'
ORDER BY o.date;

-- ===========================================================
--  UPDATES
-- ===========================================================

-- 1) Atualizar o telefone da cliente Ana Clara
UPDATE customers
SET phone = '11988887777'
WHERE email = 'ana.clara@example.com';

-- 2) Dar 10% de desconto em livros com preço acima de R$80,00
UPDATE products
SET price = price * 0.90
WHERE price > 80.00;

-- 3) Corrigir o total do pedido 5 (exemplo de ajuste manual)
UPDATE orders
SET total = 59.80
WHERE id = 5;

-- ===========================================================
--  DELETES
-- ===========================================================

-- 1) Remover um item específico do pedido 5
DELETE FROM orders_products
WHERE order_id = 5
  AND product_id = 6;

-- 2) Remover o pedido 5 (por exemplo, cancelado)
DELETE FROM orders
WHERE id = 5;

-- 3) Remover cliente sem pedidos associados (ex.: id = 4)
DELETE FROM customers
WHERE id = 4
  AND NOT EXISTS (
      SELECT 1
      FROM orders o
      WHERE o.customer_id = customers.id
  );

-- ===========================================================
--  FIM DO SCRIPT
-- ===========================================================
