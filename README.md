# SQL Joins

Explore inner, outer and cross joins over customer, order and payment data. An unmatched order and a customer without orders make changes in result shape easy to see.

## Run the exercises

Run [sample_data.sql](sample_data.sql), followed by [SQL_JOINS.sql](SQL_JOINS.sql) in a fresh SQLite 3.39+ database or a fresh MySQL 8 schema. The examples use synthetic data. Start with a fresh database to repeat the exercise.

## Check your results

- The full-join example has 5 rows, including customer 3 and order 104 with customer ID 99.
- Ama made a payment and placed no orders.
- Ira's totals are 200 in orders and 120 in payments across multiple records in each table.

## Files

- [SQL_JOINS.sql](SQL_JOINS.sql) contains the worked queries.
- [sample_data.sql](sample_data.sql) creates the small synthetic dataset used in the examples.
