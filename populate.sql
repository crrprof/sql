-- ============================
--  INSERT DATA - CORAL STORE
-- ============================

-- CUSTOMERS
INSERT INTO customers (id, name, email, password, phone, address) VALUES
(1, 'Ana Clara', 'ana.clara@example.com', 'senha123', '11999990001', 'Rua das Marés, 101 - Bairro Coral'),
(2, 'Bruno Souza','bruno.souza@example.com','senha123', '11999990002', 'Av. Atlântica, 200 - Bairro Oceano'),
(3, 'Carla Mendes','carla.mendes@example.com','senha123','11999990003', 'Rua das Conchas, 45 - Centro'),
(4, 'Diego Lima', 'diego.lima@example.com', 'senha123', '11999990004', 'Rua do Farol, 300 - Bairro Porto');

-- PRODUCTS
INSERT INTO products (id, name, description, price, page_qty, isbn) VALUES
(1, 'Mar de Coral', 'Romance ambientado em uma pequena cidade litorânea.', 49.90, 320, '978-65-0001-000-1'),
(2, 'Som das Marés', 'Coletânea de contos sobre histórias à beira-mar.',    39.90, 250, '978-65-0001-000-2'),
(3, 'Oceano em Chamas', 'Suspense policial em um porto movimentado.',       59.90, 410, '978-65-0001-000-3'),
(4, 'Guia de Flores Costeiras', 'Livro ilustrado sobre flores litorâneas.', 79.90, 190, '978-65-0001-000-4'),
(5, 'SQL para Iniciantes', 'Introdução prática ao SQL.',                     99.90, 420, '978-65-0001-000-5'),
(6, 'Contos da Livraria Coral', 'Histórias curtas dentro da Coral Store.',   29.90, 180,'978-65-0001-000-6');

-- ORDERS
INSERT INTO orders (id, customer_id, total, date) VALUES
(1, 1, 109.70, '2025-11-01'),
(2, 2,  99.80, '2025-11-02'),
(3, 1,  99.90, '2025-11-05'),
(4, 3, 119.80, '2025-11-06'),
(5, 4,  89.70, '2025-11-07');

-- ORDER ITEMS
INSERT INTO orders_products (order_id, product_id, quantity) VALUES
(1, 1, 1),
(1, 6, 2),
(2, 2, 1),
(2, 3, 1),
(3, 5, 1),
(4, 4, 1),
(4, 2, 1),
(5, 6, 3);
