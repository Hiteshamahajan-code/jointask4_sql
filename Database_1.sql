CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price NUMERIC(10, 2) NOT NULL CHECK (price > 0),
    stock_quantity INT NOT NULL DEFAULT 0
);

select * from products

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    city VARCHAR(50)
);
select * from customers

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    product_id INT NOT NULL,
    order_date DATE NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);
select * from orders

INSERT INTO products (name, category, price, stock_quantity) VALUES
('Samsung Galaxy S23', 'Mobiles', 79999.00, 50),
('LG 4K UHD TV', 'Electronics', 45000.50, 20),
('Running Shoes', 'Footwear', 1999.99, 150),
('Hardcover Notebook', 'Stationery', 149.00, 300),
('Gaming Headset', 'Electronics', 4500.00, 80);

select * from products

INSERT INTO customers (first_name, last_name, email, city) VALUES
('Ravi', 'Kumar', 'ravi.k@example.com', 'Bangalore'),
('Priya', 'Sharma', 'priya.s@example.com', 'Delhi'),
('Amit', 'Verma', 'amit.v@example.com', 'Mumbai');

select * from customers

INSERT INTO orders (customer_id, product_id, order_date, quantity) VALUES
(1, 1, '2025-09-20', 1),  
(2, 3, '2025-09-21', 2),  
(3, 2, '2025-09-21', 1),  
(1, 4, '2025-09-22', 5),  
(2, 5, '2025-09-23', 1);

select * from orders

SELECT
    c.first_name AS customer_first_name,
    c.last_name AS customer_last_name,
    p.name AS product_name,
    p.price AS product_price,
    o.quantity,
    (p.price * o.quantity) AS total_amount,
    o.order_date
FROM orders AS o
INNER JOIN customers AS c ON o.customer_id = c.customer_id
INNER JOIN products AS p ON o.product_id = p.product_id
ORDER BY o.order_date DESC;