# Rule-to-Constraint Matrix

| Business rule | Table | SQL constraint |
|---|---|---|
| Customer email is present | Customers | NOT NULL |
| Customer email is unique | Customers | UNIQUE |
| Product price is non-negative | Products | CHECK (price >= 0) |
| Stock is non-negative | Products | CHECK (stock_quantity >= 0) |
| Order references an existing customer | Orders | FOREIGN KEY |
| Order status is from the approved list | Orders | CHECK |
| Order item references an existing order | Order_Items | FOREIGN KEY |
| Order item references an existing product | Order_Items | FOREIGN KEY |
| Quantity is positive | Order_Items | CHECK (quantity > 0) |
| Unit price is positive | Order_Items | CHECK (unit_price > 0) |
| Product occurs once per order | Order_Items | UNIQUE (order_id, product_id) |
| Payment references an existing order | Payments | FOREIGN KEY |
| One payment row per order | Payments | UNIQUE (order_id) |
| Payment amount is positive | Payments | CHECK (amount > 0) |
| Payment status is approved | Payments | CHECK |

## Notes
The constraints enforce the listed rules at database level. MySQL 8.0.16 or later is recommended for enforced CHECK constraints.
