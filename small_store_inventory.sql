-- Small Store Inventory System (MySQL)

CREATE DATABASE IF NOT EXISTS small_store_inventory;
USE small_store_inventory;

CREATE TABLE IF NOT EXISTS products (
  code           VARCHAR(12)   PRIMARY KEY,
  name           VARCHAR(100)  NOT NULL,
  category       VARCHAR(50)   DEFAULT 'General',
  price          DECIMAL(10,2) NOT NULL,
  qty            INT           NOT NULL DEFAULT 0,
  reorder_level  INT           NOT NULL DEFAULT 5
);

CREATE TABLE IF NOT EXISTS stock_movements (
  id            INT AUTO_INCREMENT PRIMARY KEY,
  product_code  VARCHAR(12)   NOT NULL,
  change_qty    INT           NOT NULL,
  note          VARCHAR(50),
  amount        DECIMAL(10,2) DEFAULT 0,
  created_at    TIMESTAMP     DEFAULT CURRENT_TIMESTAMP
);

-- Sample data
INSERT INTO products (code, name, category, price, qty, reorder_level) VALUES
  ('NDL01', 'Instant noodles',       'Food',      14.00,  24, 10),
  ('SOD01', 'Soda mismo',            'Drinks',    20.00,  12,  6),
  ('CFE01', '3-in-1 coffee sachet',  'Drinks',     8.00,  40, 15),
  ('SOP01', 'Bar soap',              'Household', 18.00,   4,  5),
  ('CND01', 'Candy (per piece)',     'Snacks',     1.00, 100, 30);

INSERT INTO stock_movements (product_code, change_qty, note) VALUES
  ('NDL01',  24, 'Initial stock'),
  ('SOD01',  12, 'Initial stock'),
  ('CFE01',  40, 'Initial stock'),
  ('SOP01',   4, 'Initial stock'),
  ('CND01', 100, 'Initial stock');

-- Useful queries

-- Sell one item (reduce stock and log the sale)
UPDATE products SET qty = qty - 1 WHERE code = 'NDL01' AND qty > 0;
INSERT INTO stock_movements (product_code, change_qty, note, amount)
  SELECT code, -1, 'Sold', price FROM products WHERE code = 'NDL01';

-- Restock one item
UPDATE products SET qty = qty + 10 WHERE code = 'SOD01';
INSERT INTO stock_movements (product_code, change_qty, note) VALUES ('SOD01', 10, 'Restocked');

-- Low-stock and out-of-stock products
SELECT code, name, qty, reorder_level,
       CASE WHEN qty = 0 THEN 'Out of stock' ELSE 'Low stock' END AS status
FROM products
WHERE qty <= reorder_level
ORDER BY qty;

-- Total stock value
SELECT SUM(qty * price) AS stock_value FROM products;

-- Today's sales
SELECT COALESCE(SUM(amount), 0) AS sales_today
FROM stock_movements
WHERE note = 'Sold' AND DATE(created_at) = CURDATE();

-- Recent stock movements
SELECT m.created_at, p.name, m.change_qty, m.note
FROM stock_movements m
LEFT JOIN products p ON p.code = m.product_code
ORDER BY m.created_at DESC
LIMIT 10;
