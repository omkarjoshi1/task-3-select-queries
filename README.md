<<<<<<< HEAD
# Task 3: SELECT Queries, Filtering, Sorting, and Aggregation

## 📌 Objective
Learn to retrieve data from the database using various `SELECT` queries with conditions, sorting, limits, pattern matching, joins, and aggregations.

## 🛠 Tools Used
- MySQL Workbench (for running SQL queries)
- Git & GitHub (for version control and submission)

## 📂 Files in this Repository
- `task3_selects.sql` → SQL script containing all SELECT query examples
- `README.md` → This documentation file

## 📖 Queries Covered
1. **Basic SELECT** – Selecting all columns or specific columns from a table.
2. **Filtering with WHERE** – Using conditions with `=`, `<`, `>`, `AND`, `OR`.
3. **Pattern Matching** – Using `LIKE` with wildcards (`%` and `_`).
4. **NULL Checks** – `IS NULL` and `IS NOT NULL`.
5. **Range Filtering** – Using `BETWEEN` for numeric and date ranges.
6. **IN Clause** – Filtering by multiple values.
7. **Sorting Results** – `ORDER BY` with `ASC`/`DESC`.
8. **Limiting Output** – Using `LIMIT` to restrict the number of rows.
9. **DISTINCT Values** – Removing duplicate rows.
10. **Aliasing** – Renaming columns or tables in results.
11. **JOINs** – Combining data from multiple tables.
12. **Aggregation** – Using `COUNT`, `SUM`, and `GROUP BY`.
13. **HAVING Clause** – Filtering aggregated results.

## 📝 Sample Queries
```sql
-- Select all rows from Users table
SELECT * FROM Users;

-- Select specific columns
SELECT UserID, Name, Email FROM Users;

-- Filtering with WHERE
SELECT ProductID, Name, Price
FROM Products
WHERE Price > 1000;

-- Pattern matching
SELECT Name FROM Products
WHERE Name LIKE '%phone%';

-- Join example
SELECT u.Name AS CustomerName, o.OrderID, o.TotalAmount
FROM Orders o
JOIN Users u ON o.UserID = u.UserID
ORDER BY o.OrderDate DESC;
=======
# task-3-select-queries
task 3
>>>>>>> c6bc7fa30985b7cf4874477da7e2f92d8949f148
