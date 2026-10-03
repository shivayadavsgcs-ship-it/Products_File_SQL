# 🛒 SQL Database Design & Inventory Analysis: Products Dataset

## 📌 Project Overview
This project demonstrates database schema design, Data Manipulation Language (DML) workflows, conditional updates, and aggregate data analysis using **MySQL / Relational Database Management System (RDBMS)**[span_1](start_span)[span_1](end_span)[span_2](start_span)[span_2](end_span)[span_3](start_span)[span_3](end_span).

---

## 🛠️ Key SQL Concepts & Techniques

### 1. Database Schema & Integrity Constraints (DDL)
- **Table Architecture:** Created structured relational entities (`products` and `product_id`)[span_4](start_span)[span_4](end_span)[span_5](start_span)[span_5](end_span).
- **Data Integrity:** Implemented `PRIMARY KEY`, `UNIQUE`, and `FOREIGN KEY` constraints to ensure relational data consistency[span_6](start_span)[span_6](end_span)[span_7](start_span)[span_7](end_span).
- **Data Typing:** Utilized standard data types including `INT`, `VARCHAR`, `DECIMAL(10,2)`, and `DATETIME`[span_8](start_span)[span_8](end_span).

### 2. Data Insertion & Conditional Processing (DML)
- **Batch Data Loading:** Populated product catalogs and relational records[span_9](start_span)[span_9](end_span)[span_10](start_span)[span_10](end_span).
- **Dynamic Updates:** Leveraged conditional logic using `CASE...WHEN` statements to apply multi-tier price updates based on product identifiers[span_11](start_span)[span_11](end_span)[span_12](start_span)[span_12](end_span).

### 3. Data Querying & Analytical Aggregations (DQL)
- **Category-wise Revenue Analysis:** Calculated cumulative product pricing using `GROUP BY` and `SUM()`[span_13](start_span)[span_13](end_span).
- **Price Benchmarking:** Computed `MAX()` and `MIN()` price thresholds per category[span_14](start_span)[span_14](end_span).
- **Calculated Fields & Filtering:** Computed projected annual values (`price * 12`) and filtered records with `WHERE` clauses[span_15](start_span)[span_15](end_span).
- **Result Sorting:** Organized analytical outputs using `ORDER BY` in ascending and descending sequences[span_16](start_span)[span_16](end_span).

---

## 📂 Core SQL Workflow & Logic

| Operation Type | SQL Commands & Implementation |
| :--- | :--- |
| **DDL** | `CREATE TABLE products`, `CREATE TABLE product_id` (Primary & Foreign Keys)[span_17](start_span)[span_17](end_span)[span_18](start_span)[span_18](end_span) |
| **DML** | `INSERT INTO`, `UPDATE products SET price = CASE...`[span_19](start_span)[span_19](end_span)[span_20](start_span)[span_20](end_span)[span_21](start_span)[span_21](end_span) |
| **Aggregation** | `GROUP BY category`, `SUM(price)`, `MAX(price)`, `MIN(price)`[span_22](start_span)[span_22](end_span) |
| **Data Filtering & Ordering** | `WHERE id = 5`, `WHERE price * 12 > 50000`, `ORDER BY`[span_23](start_span)[span_23](end_span)[span_24](start_span)[span_24](end_span) |

---

## 🚀 How to Run the Script
1. Open the file in MySQL Workbench, DBeaver, or any preferred SQL IDE[span_25](start_span)[span_25](end_span).
2. Temporarily disable safe update mode before running batch updates[span_26](start_span)[span_26](end_span):
   ```sql
   SET SQL_Safe_Updates = 0;
