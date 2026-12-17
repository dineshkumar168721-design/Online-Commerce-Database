-- Sample fixture data for CommerceDB.
-- Run after V1__create_commerce_tables.sql on a fresh database.
USE CommerceDB;

INSERT INTO Customers (customer_name, email, phone) VALUES
('Arun', 'arun@gmail.com', '9876543210'),
('Priya', 'priya@gmail.com', '9876543211'),
('Karthik', 'karthik@gmail.com', '9876543212');

INSERT INTO Products (product_name, price, stock_quantity) VALUES
('Laptop', 55000.00, 10),
('Mouse', 500.00, 50),
('Keyboard', 1200.00, 30),
('Monitor', 12000.00, 15);

INSERT INTO Orders (customer_id, order_status) VALUES
(1, 'Pending'),
(2, 'Processing'),
(3, 'Delivered');

INSERT INTO Order_Items (order_id, product_id, quantity, unit_price) VALUES
(1, 1, 1, 55000.00),
(1, 2, 2, 500.00),
(2, 3, 1, 1200.00),
(3, 4, 1, 12000.00);

INSERT INTO Payments (order_id, amount, payment_status) VALUES
(1, 56000.00, 'Pending'),
(2, 1200.00, 'Paid'),
(3, 12000.00, 'Paid');
