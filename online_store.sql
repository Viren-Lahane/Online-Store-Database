CREATE DATABASE online_store;
USE online_store;

CREATE TABLE customers (
 customer_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    address VARCHAR(255)
);

CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10, 2),
    stock_quantity INT
);

CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    status VARCHAR(20),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    order_item_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    subtotal DECIMAL(10, 2),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    amount DECIMAL(10, 2),
    payment_date DATE,
    method VARCHAR(30),
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);


INSERT INTO customers (name, email, phone, address)
VALUES
('John Doe', 'john@example.com', '9876543210', 'New York'),
('Jane Smith', 'jane@example.com', '8765432109', 'California');

INSERT INTO products (name, category, price, stock_quantity)
VALUES
('Laptop', 'Electronics', 65000, 10),
('Headphones', 'Electronics', 2000, 50),
('T-shirt', 'Clothing', 800, 100);

INSERT INTO orders (customer_id, order_date, status)
VALUES
(1, '2025-10-04', 'Delivered'),
(2, '2025-10-03', 'Pending');

INSERT INTO order_items (order_id, product_id, quantity, subtotal)
VALUES
(1, 1, 1, 65000),
(2, 2, 2, 4000);

INSERT INTO payments (order_id, amount, payment_date, method)
VALUES
(1, 65000, '2025-10-04', 'Credit Card');