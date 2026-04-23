CREATE DATABASE dtb_ss3;
USE dtb_ss3;


DROP TABLE IF EXISTS products;

CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(100) NOT NULL,
    original_price DECIMAL(19,2) NOT NULL CHECK(original_price > 0)
);

INSERT INTO products (product_id, product_name, category, original_price)
VALUES 
(1, 'iPhone 15', 'Electronics', 2000000),
(2, 'Samsung Refrige', 'Electrontes', 150000),
(3, 'Water Spinach', 'Food', 10000),
(4, 'Filtered Fresh Milk 4', 'Food', 28000);

UPDATE products
SET original_price = original_price * 0.9 
WHERE category = 'Food';