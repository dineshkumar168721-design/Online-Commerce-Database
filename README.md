# Online Commerce Database – RabTech Academy Internship Task 02

## Project purpose
This project translates business rules into an executable MySQL relational model.

## Technology
- MySQL 8.0.16+
- MySQL Workbench
- SQL

## Database tables
1. `Customers` – customer details.
2. `Products` – catalogue and stock.
3. `Orders` – customer orders.
4. `Order_Items` – products and quantities within orders.
5. `Payments` – payment record for an order.

## Folder structure
```text
CommerceDatabaseProject/
├── README.md
├── sql/
│   ├── 01_schema.sql
│   ├── 02_seed_data.sql
│   ├── 03_negative_tests.sql
│   └── migrations/
│       └── V1__create_commerce_tables.sql
└── documentation/
    ├── business_rules.md
    ├── rule_constraint_matrix.md
    ├── Commerce_ER_Diagram.png
    └── Commerce_ER_Diagram.mmd
```

## Run the project (fresh database)
1. Open MySQL Workbench and connect to your local MySQL server.
2. Open and execute `sql/01_schema.sql` once. This creates the database and tables.
3. Open and execute `sql/02_seed_data.sql` once to insert sample records.
4. Check the data using:
   ```sql
   USE CommerceDB;
   SELECT * FROM Customers;
   SELECT * FROM Products;
   SELECT * FROM Orders;
   SELECT * FROM Order_Items;
   SELECT * FROM Payments;
   ```
5. Open `sql/03_negative_tests.sql`. Select and execute each INSERT separately. Each is intentionally invalid and should be rejected by a relevant constraint.

## Migration
`sql/migrations/V1__create_commerce_tables.sql` is the versioned initial migration for a fresh database. Run it once only. Do not run both this migration and `01_schema.sql` against the same database because they create the same tables.

## Important
- The seed data uses the first generated IDs (1, 2, 3, etc.). Run it only once on a newly created empty schema.
- Negative tests intentionally produce SQL errors; this is the expected result.
- The model allows one payment row per order. Real payment systems may require multiple payment attempts/refunds and a different design.
- This is a learning/demo project. Do not put real customer data or passwords in the repository.

## Deliverables
- ER diagram (PNG and Mermaid source)
- Business rules
- Rule-to-constraint matrix
- SQL schema and versioned migration
- Seed data
- Negative SQL tests
