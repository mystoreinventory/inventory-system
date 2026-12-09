-- Small Store Inventory System (MySQL) - phone-friendly version
-- Paste into the SQL tab of phpMyAdmin. Uses the database you are already in.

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

-- Low-stock products
SELECT code, name, qty, reorder_level FROM products WHERE qty <= reorder_level;
