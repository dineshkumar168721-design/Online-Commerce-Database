# Commerce Database – Business Rules

## Project overview
A MySQL relational database for a small online commerce system. It stores customers, products, orders, order line items and payments.

## Business rules
1. Every customer must have a name and a unique, non-null email address.
2. Product price and stock quantity cannot be negative.
3. Every order must belong to an existing customer.
4. Order status must be Pending, Processing, Shipped, Delivered or Cancelled.
5. Every order item must reference an existing order and product.
6. Order item quantity and unit price must be greater than zero.
7. A product may appear only once in a given order.
8. Each payment must reference an existing order; this model permits one payment record per order.
9. Payment amount must be greater than zero and status must be Pending, Paid, Failed or Refunded.

## Tables
Customers, Products, Orders, Order_Items and Payments.
