-- MySQL 8.0.16+ | University Management Database
-- Run once in an empty schema or with just the matching empty Students table.
-- No existing database or table is dropped. Run section 3 separately to repeat reports.
CREATE DATABASE IF NOT EXISTS university_management;
USE university_management;

-- 1. Structure. Default InnoDB engine. Parent tables come first.
CREATE TABLE IF NOT EXISTS Students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    date_of_birth DATE NOT NULL,
    starting_date DATE NOT NULL
);

CREATE TABLE Teachers (
    teacher_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    department VARCHAR(80) NOT NULL
);

CREATE TABLE Courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    teacher_id INT NOT NULL,
    FOREIGN KEY (teacher_id) REFERENCES Teachers(teacher_id)
);

CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enrollment_date DATE NOT NULL,
    UNIQUE (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);
-- Supports date-range searches within one course.
CREATE INDEX idx_course_date ON Enrollments(course_id, enrollment_date);

CREATE TABLE Grades (
    grade_id INT PRIMARY KEY AUTO_INCREMENT,
    enrollment_id INT NOT NULL UNIQUE,
    grade_value DECIMAL(5,2) NOT NULL CHECK (grade_value BETWEEN 0 AND 100),
    FOREIGN KEY (enrollment_id) REFERENCES Enrollments(enrollment_id)
);

-- 2. Fictional records with explicit IDs for repeatable examples.
START TRANSACTION;
INSERT INTO Students (student_id, first_name, last_name, email, date_of_birth, starting_date) VALUES
(1,'Ana','Rios','ana@example.com','2004-02-12','2026-10-01'),
(2,'Ben','Lee','ben@example.com','2005-04-15','2026-10-01'),
(3,'Carla','Vega','carla@example.com','2003-08-21','2026-10-01'),
(4,'David','Kim','david@example.com','2004-11-05','2026-10-01'),
(5,'Eva','Cruz','eva@example.com','2005-07-08','2026-10-01');

INSERT INTO Teachers (teacher_id, first_name, last_name, email, department) VALUES
(1,'Juan','Vargas','juan@example.com','Computing'),
(2,'Sara','Klein','sara@example.com','Mathematics');

INSERT INTO Courses (course_id, course_name, teacher_id) VALUES
(1,'Python',1),(2,'Databases',1),(3,'Statistics',2);

INSERT INTO Enrollments (enrollment_id, student_id, course_id, enrollment_date) VALUES
(1,1,1,'2026-10-01'),(2,1,2,'2026-10-02'),
(3,2,1,'2026-10-02'),(4,2,3,'2026-10-03'),
(5,3,2,'2026-10-03'),(6,3,3,'2026-10-04'),
(7,4,1,'2026-10-05'),(8,4,2,'2026-10-05');

INSERT INTO Grades (grade_id, enrollment_id, grade_value) VALUES
(1,1,95),(2,2,85),(3,3,75),(4,4,90),(5,5,80),(6,6,100),(7,7,70);
COMMIT;

-- 3. Reports. Rerun this section freely after USE university_management.
-- Q1. Who teaches each course?
SELECT c.course_name, t.first_name, t.last_name, t.department
FROM Courses c JOIN Teachers t ON c.teacher_id = t.teacher_id
ORDER BY c.course_id;

-- Q2. Student records, including pending grades.
SELECT s.first_name, s.last_name, c.course_name, g.grade_value
FROM Enrollments e JOIN Students s ON s.student_id = e.student_id
JOIN Courses c ON c.course_id = e.course_id
LEFT JOIN Grades g ON g.enrollment_id = e.enrollment_id
ORDER BY e.enrollment_id;

-- Q3. How many courses and what average does each student have?
SELECT s.student_id, s.first_name, s.last_name, COUNT(e.enrollment_id) AS courses,
       ROUND(AVG(g.grade_value),2) AS average_grade
FROM Students s LEFT JOIN Enrollments e ON e.student_id = s.student_id
LEFT JOIN Grades g ON g.enrollment_id = e.enrollment_id
GROUP BY s.student_id, s.first_name, s.last_name ORDER BY s.student_id;

-- Q4. How many students enrolled, how many received a grade, and what is the mean?
SELECT c.course_name, COUNT(e.enrollment_id) AS enrolled,
       COUNT(g.grade_id) AS graded, ROUND(AVG(g.grade_value),2) AS average_grade
FROM Courses c LEFT JOIN Enrollments e ON e.course_id = c.course_id
LEFT JOIN Grades g ON g.enrollment_id = e.enrollment_id
GROUP BY c.course_id, c.course_name ORDER BY c.course_id;

-- Q5. Which enrollments still need a grade?
SELECT s.first_name, s.last_name, c.course_name
FROM Enrollments e JOIN Students s ON s.student_id = e.student_id
JOIN Courses c ON c.course_id = e.course_id
LEFT JOIN Grades g ON g.enrollment_id = e.enrollment_id
WHERE g.grade_id IS NULL ORDER BY e.enrollment_id;

-- Q6. Which students have no enrollment?
SELECT s.first_name, s.last_name FROM Students s
LEFT JOIN Enrollments e ON e.student_id = s.student_id
WHERE e.enrollment_id IS NULL ORDER BY s.student_id;

-- Q7. Which Python enrollments occurred in the first three days?
SELECT enrollment_id, student_id, enrollment_date FROM Enrollments
WHERE course_id = 1 AND enrollment_date BETWEEN '2026-10-01' AND '2026-10-03'
ORDER BY enrollment_date, enrollment_id;

-- 4. CRUD demonstration. Select the entire transaction, including ROLLBACK.
-- Enrollment 8 is pending in the original sample. Use only on the untouched sample.
START TRANSACTION;
INSERT INTO Grades (grade_id, enrollment_id, grade_value) VALUES (900,8,88);
SELECT * FROM Grades WHERE grade_id = 900;
UPDATE Grades SET grade_value = 92 WHERE grade_id = 900 AND enrollment_id = 8;
SELECT * FROM Grades WHERE grade_id = 900;
DELETE FROM Grades WHERE grade_id = 900 AND enrollment_id = 8;
SELECT COUNT(*) AS remaining_demo_rows FROM Grades WHERE grade_id = 900;
ROLLBACK;
