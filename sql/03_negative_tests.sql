-- Negative tests: each statement is expected to FAIL.
-- Run one statement at a time in MySQL Workbench.
USE CommerceDB;

-- 1. Duplicate email: expected UNIQUE constraint error.
INSERT INTO Customers (customer_name, email)
VALUES ('Test User', 'arun@gmail.com');

-- 2. Negative price: expected CHECK constraint error.
INSERT INTO Products (product_name, price, stock_quantity)
VALUES ('Invalid Product', -100, 10);

-- 3. Unknown customer: expected FOREIGN KEY constraint error.
INSERT INTO Orders (customer_id, order_status)
VALUES (9999, 'Pending');

-- 4. Negative quantity: expected CHECK constraint error.
INSERT INTO Order_Items (order_id, product_id, quantity, unit_price)
VALUES (1, 1, -5, 500);

-- 5. Negative payment amount: expected CHECK constraint error.
-- Use an unused valid order_id if you change the sample data.
INSERT INTO Payments (order_id, amount, payment_status)
VALUES (1, -500, 'Paid');
