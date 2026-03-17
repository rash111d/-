DROP TABLE IF EXISTS sales;
DROP TABLE IF EXISTS products;

CREATE TABLE products(
	id INT PRIMARY KEY,
	name VARCHAR(100),
	price INT
);

CREATE TABLE sales (
	id INT PRIMARY KEY,
	product_id INT,
	qty INT
);

INSERT INTO products(id,name,price) VALUES
(1, 'Phone', 100000),
(2, 'Laptop', 3000000),
(3, 'Mouse', 5000);

INSERT INTO sales (id, product_id,qty) VALUES
(1,1,2),
(2,2,1);

SELECT * FROM products;

SELECT * FROM products
WHERE price > 10000;

SELECT * FROM products
ORDER BY price ASC;

SELECT product_id, SUM(qty) AS total_qty
FROM sales
GROUP BY product_id;

SELECT p.name, s.qty
FROM products p
INNER JOIN sales s ON p.id = s.product_id