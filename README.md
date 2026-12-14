# Student Management System using MySQL

A practice project demonstrating relational database design and common SQL operations for a student management system.

## Features
- Creates a database with `students`, `courses`, and `enrollments` tables.
- Uses primary keys, foreign keys, `NOT NULL`, `UNIQUE`, and a composite unique constraint.
- Inserts sample records.
- Demonstrates `SELECT`, `WHERE`, `UPDATE`, `ORDER BY`, `INNER JOIN`, `LEFT JOIN`, `GROUP BY`, aggregate functions, and a subquery.
- Includes a commented `DELETE` example to avoid accidentally removing sample data.

## Requirements
- MySQL 8.0 or compatible MySQL server
- MySQL Workbench or another MySQL client

## How to run
1. Open `student_management.sql` in MySQL Workbench.
2. Connect to your local MySQL server.
3. Execute the complete script.
4. Run the sample `SELECT` queries and inspect the result grids.

## Database structure
- `students`: basic student details.
- `courses`: available courses and fees.
- `enrollments`: links students to courses and stores enrollment date and marks.

## Notes
This is a learning/demo project with fictional sample data. Review and run the queries yourself before describing this project in an application or interview.
