-- Student Management System using MySQL
-- Run this script in MySQL Workbench or another MySQL client.

CREATE DATABASE IF NOT EXISTS student_management;
USE student_management;

DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS students;

CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    date_of_birth DATE,
    city VARCHAR(50)
);

CREATE TABLE courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    fee DECIMAL(10,2) NOT NULL
);

CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enrollment_date DATE NOT NULL,
    marks DECIMAL(5,2),
    CONSTRAINT fk_enrollment_student FOREIGN KEY (student_id)
        REFERENCES students(student_id),
    CONSTRAINT fk_enrollment_course FOREIGN KEY (course_id)
        REFERENCES courses(course_id),
    CONSTRAINT uq_student_course UNIQUE (student_id, course_id)
);

-- Sample data
INSERT INTO students (first_name, last_name, email, date_of_birth, city) VALUES
('Aarav', 'Sharma', 'aarav@example.com', '2004-04-12', 'Noida'),
('Priya', 'Verma', 'priya@example.com', '2003-09-21', 'Delhi'),
('Rohan', 'Singh', 'rohan@example.com', '2004-01-15', 'Gurugram'),
('Neha', 'Gupta', 'neha@example.com', '2003-07-08', 'Noida'),
('Kabir', 'Khan', 'kabir@example.com', '2004-11-30', 'Ghaziabad');

INSERT INTO courses (course_name, fee) VALUES
('Java Programming', 5500.00),
('Database Management Systems', 4500.00),
('Web Development', 6000.00);

INSERT INTO enrollments (student_id, course_id, enrollment_date, marks) VALUES
(1, 1, '2026-01-10', 88.50),
(1, 2, '2026-01-12', 91.00),
(2, 1, '2026-01-11', 79.00),
(3, 3, '2026-01-15', 85.00),
(4, 2, '2026-01-17', 93.50),
(5, 1, '2026-01-20', 72.00);

-- 1. View all students
SELECT * FROM students;

-- 2. Find students from Noida
SELECT student_id, first_name, last_name, email
FROM students
WHERE city = 'Noida';

-- 3. Update a student's city (example)
UPDATE students
SET city = 'Greater Noida'
WHERE student_id = 5;

-- 4. List courses in descending order of fee
SELECT course_name, fee
FROM courses
ORDER BY fee DESC;

-- 5. INNER JOIN: students with their enrolled courses
SELECT s.student_id,
       CONCAT(s.first_name, ' ', s.last_name) AS student_name,
       c.course_name,
       e.enrollment_date,
       e.marks
FROM enrollments e
INNER JOIN students s ON e.student_id = s.student_id
INNER JOIN courses c ON e.course_id = c.course_id
ORDER BY student_name;

-- 6. Count students enrolled in each course
SELECT c.course_name, COUNT(e.student_id) AS total_students
FROM courses c
LEFT JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name;

-- 7. Average marks in each course
SELECT c.course_name, ROUND(AVG(e.marks), 2) AS average_marks
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name;

-- 8. Students scoring 80 or above
SELECT s.first_name, s.last_name, c.course_name, e.marks
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses c ON e.course_id = c.course_id
WHERE e.marks >= 80
ORDER BY e.marks DESC;

-- 9. Subquery: students with marks above the overall average
SELECT s.first_name, s.last_name, e.marks
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
WHERE e.marks > (SELECT AVG(marks) FROM enrollments);

-- 10. Delete example (commented to preserve sample data)
-- DELETE FROM enrollments WHERE enrollment_id = 6;
