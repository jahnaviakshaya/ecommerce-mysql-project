# E-Commerce MySQL Database Project

A beginner-friendly e-commerce database project built using MySQL 8.0.

## Project Overview

This project demonstrates how a relational database can be designed for an e-commerce business.

The database manages:

- Customers
- Products
- Product categories
- Orders
- Order items
- Payments
- Inventory
- Suppliers
- Product reviews

## Technologies Used

- MySQL 8.0
- SQL
- MySQL Command Line Client
- Git
- GitHub

## Database Tables

The project currently contains 10 tables:

1. users
2. categories
3. products
4. inventory
5. suppliers
6. product_suppliers
7. orders
8. order_items
9. payments
10. reviews

## SQL Concepts Practiced

- CREATE DATABASE
- CREATE TABLE
- INSERT
- SELECT
- UPDATE
- WHERE
- JOIN
- GROUP BY
- HAVING
- ORDER BY
- SUM()
- AVG()
- COUNT()
- Primary Keys
- Foreign Keys
- Composite Primary Keys
- UNIQUE constraints
- NOT NULL constraints
- CHECK constraints
- AUTO_INCREMENT

## Example Analytics

The database can be used to answer questions such as:

- What is the total revenue?
- Who are the highest-spending customers?
- What are the best-selling products?
- Which products are low in stock?
- Which products are out of stock?
- What is the total inventory value?
- Which products have the highest ratings?
- Which suppliers provide each product?

## Project Structure

```text
ecommerce-mysql-project/
│
├── README.md
│
└── sql/
    ├── 01_create_database.sql
    ├── 02_create_tables.sql
    ├── 03_insert_data.sql
    └── 04_queries.sql