-- Create Database
CREATE DATABASE student_management;
USE student_management;

-- =========================
-- 1. Creating Tables
-- =========================

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    class INT,
    age INT,
    gender VARCHAR(10)
);

CREATE TABLE subjects (
    subject_id INT PRIMARY KEY,
    subject_name VARCHAR(50)
);

CREATE TABLE marks (
    mark_id INT PRIMARY KEY,
    student_id INT,
    subject_id INT,
    marks INT,
    exam_date DATE,
    FOREIGN KEY(student_id) REFERENCES students(student_id),
    FOREIGN KEY(subject_id) REFERENCES subjects(subject_id)
);

-- =========================
-- 2. Insert Data
-- =========================

INSERT INTO students VALUES
(1, 'Anjali', 5, 10, 'Female'),
(2, 'Rohit', 6, 11, 'Male'),
(3, 'Kiran', 5, 10, 'Male'),
(4, 'Swathi', 7, 12, 'Female'),
(5, 'Manoj', 6, 11, 'Male'),
(6, 'Chaitra', 7, 12, 'Female');

INSERT INTO subjects VALUES
(101, 'Maths'),
(102, 'Science'),
(103, 'English');

INSERT INTO marks VALUES
(1, 1, 101, 89, '2024-01-10'),
(2, 1, 102, 78, '2024-01-10'),
(3, 2, 101, 67, '2024-01-10'),
(4, 3, 101, 92, '2024-01-10'),
(5, 4, 103, 85, '2024-01-10'),
(6, 5, 102, 56, '2024-01-10');

-- =========================
-- 3. Simple Queries
-- =========================

SELECT * FROM students;
SELECT * FROM subjects;
SELECT * FROM marks;

-- =========================
-- 4. WHERE Conditions
-- =========================

-- Students in class 6
SELECT * FROM students WHERE class = 6;

-- Students aged above 10
SELECT * FROM students WHERE age > 10;

-- Students whose name starts with 'S'
SELECT * FROM students WHERE student_name LIKE 'S%';

-- =========================
-- 5. ORDER BY
-- =========================

SELECT * FROM students ORDER BY student_name ASC;
SELECT * FROM students ORDER BY age DESC;

-- =========================
-- 6. JOIN Queries
-- =========================

-- Student marks with subject names
SELECT s.student_name, sub.subject_name, m.marks
FROM marks m
JOIN students s ON m.student_id = s.student_id
JOIN subjects sub ON m.subject_id = sub.subject_id;

-- =========================
-- 7. GROUP BY Queries
-- =========================

-- Count students in each class
SELECT class, COUNT(*) AS total_students
FROM students
GROUP BY class;

-- Average marks per subject
SELECT sub.subject_name, AVG(m.marks) AS avg_marks
FROM marks m
JOIN subjects sub ON m.subject_id = sub.subject_id
GROUP BY sub.subject_name;

-- =========================
-- 8. HAVING Clause
-- =========================

-- Subjects with average marks > 70
SELECT subject_id, AVG(marks) AS avg_marks
FROM marks
GROUP BY subject_id
HAVING AVG(marks) > 70;

-- =========================
-- 9. Subqueries
-- =========================

-- Students scoring above class average in Maths
SELECT student_name
FROM students
WHERE student_id IN (
    SELECT student_id
    FROM marks
    WHERE marks > (SELECT AVG(marks) FROM marks WHERE subject_id = 101)
);

-- =========================
-- 10. UPDATE & DELETE
-- =========================

UPDATE students SET age = 11 WHERE student_id = 1;
DELETE FROM students WHERE student_id = 6;

-- =========================
-- 11. CREATE VIEW
-- =========================

CREATE VIEW student_score_view AS
SELECT s.student_name, sub.subject_name, m.marks
FROM marks m
JOIN students s ON m.student_id = s.student_id
JOIN subjects sub ON m.subject_id = sub.subject_id;

-- =========================
-- 12. Stored Procedure
-- =========================

DELIMITER $$
CREATE PROCEDURE get_student_details(IN id INT)
BEGIN
    SELECT * FROM students WHERE student_id = id;
END $$
DELIMITER ;

-- =========================
-- 13. Functions
-- =========================

DELIMITER $$
CREATE FUNCTION calculate_grade(m INT)
RETURNS VARCHAR(10)
DETERMINISTIC
BEGIN
    IF m >= 90 THEN 
        RETURN 'A';
    ELSEIF m >= 75 THEN
        RETURN 'B';
    ELSEIF m >= 60 THEN
        RETURN 'C';
    ELSE 
        RETURN 'D';
    END IF;
END $$
DELIMITER ;
