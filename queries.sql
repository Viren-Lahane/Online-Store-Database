USE online_store;

-- Show all customers
SELECT * FROM customers;

-- List all products with low stock
SELECT name, stock_quantity FROM products WHERE stock_quantity < 20;

-- Display orders with customer name
SELECT o.order_id, c.name, o.order_date, o.status
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id;

-- Calculate total revenue
SELECT SUM(amount) AS total_revenue FROM payments;
