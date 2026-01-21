Advanced MySQL Data Modeling and Schema Normalization
📌 Project Overview

This project demonstrates the process of analyzing a legacy denormalized database and transforming it into a well-structured, normalized schema (up to Third Normal Form – 3NF) using MySQL. The objective is to reduce data redundancy, improve data integrity, and design a scalable relational database model.

🛠️ Tools & Technologies

MySQL Server – Database creation, schema implementation, and data migration

MySQL Workbench – Schema design and ER diagram generation

SQL – DDL, DML, and migration scripts

📂 Project Description

The project begins with a single denormalized table (legacy_orders) containing customer, product, and order information. This structure leads to data duplication and update anomalies.

The legacy schema is analyzed and decomposed into the following normalized tables:
customers
products
orders
order_items

The new schema follows 1NF, 2NF, and 3NF principles by separating entities, defining primary and foreign keys, and eliminating transitive dependencies.
🔄 Data Migration
Data is migrated from the legacy table to the normalized schema using INSERT INTO ... SELECT DISTINCT statements to ensure:
No duplicate records
Proper entity separation
Referential integrity between tables

📊 ER Diagram
An Entity-Relationship (ER) Diagram is created using MySQL Workbench to visually represent:
Entity relationships
Primary and foreign keys
One-to-many associations between tables
The ER diagram is exported as a PDF for documentation and submission purposes.

✅ Key Features
Legacy database analysis
3NF-compliant relational schema
Clean and modular table design
Data migration scripts
Referential integrity using foreign keys
Query-ready normalized structure

🚀 How to Run
Import the legacy SQL script into MySQL
Execute the schema creation scripts
Run migration queries
Verify data using SELECT queries

📌 Conclusion
This project showcases best practices in database normalization, schema design, and data migration, making it suitable for academic submissions and real-world database modeling scenarios.
