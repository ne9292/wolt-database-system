# 🛵 Wolt-Style Delivery Database System

A comprehensive relational database management system (DBMS) designed for a food delivery platform, built using **SQL Server (T-SQL)**. This project models the complete workflow of a delivery service—managing cities, stores, customers, couriers (delivers), and orders.

The system implements advanced database patterns, focusing heavily on automated business logic through triggers, complex functions, custom stored procedures, and scheduled data maintenance via cursors.

---

## 📊 Database Schema (Tables)
The database consist of 5 core relational tables:
* **`city`**: Manages operational cities.
* **`stores`**: Registered restaurants and shops assigned to cities.
* **`customers`**: User accounts tracking personal details, birthdates, and loyalty points.
* **`delivers`**: Courier profiles managing vehicle license numbers, availability status, salaries, and earned performance bonuses.
* **`orders`**: The central transactional table connecting customers, couriers, and stores with full cascade-delete constraints.

---

## ⚡ Advanced Database Logic & Automation

### 1. Automated Business Triggers (8 Triggers)
* **`birthDay`**: Automatically applies a **10% discount** on the order total if the customer places it on their birthday.
* **`points`**: Loyalty program automation—adds **10% of the order value** as redeemable points to the customer's account upon purchase.
* **`over18`**: Age verification guardrail—prevents the registration of any courier under the age of 18 by rolling back the transaction.
* **`sameCity`**: Operational integrity check—guarantees that the customer, store, courier, and order destination all belong to the **same city** before processing.
* **`onTheWay`**: State machine automation—instantly switches the courier's status to `'בדרך'` (On the way) and flags the order as active when a new order is dispatched.
* **`availeble`**: Automatically resets a courier's status back to `'זמין'` (Available) the moment their order status is marked as completed (`1`).
* **`delAvaileble`**: Dispatches validation—ensures an order can only be assigned to a courier who is currently free.

### 2. Maintenance Cursors
* **`notBuy`**: A data cleanup cursor that automatically parses the customer registry and invokes a deletion procedure for inactive accounts that haven't placed an order within the last two years.

### 3. Analytics Functions
* **`storeInCity`**: Uses advanced string manipulation (`STRING_AGG`) to compile a comma-separated list of all active stores within a requested city.
* **`custBuyAlot`**: Analytical sub-query function filtering out the highest-valued transactions per individual user.
* **`amountDel`**: Tracks real-time courier dispatch metrics aggregated by the current calendar month.

---

## 🚀 How to Run
1. Download the unified script file: `wolt_database_project.sql`.
2. Open **SQL Server Management Studio (SSMS)**.
3. Connect to your database engine instance and open the file.
4. Execute the entire script to generate the database schema, seed data, triggers, and functions.
