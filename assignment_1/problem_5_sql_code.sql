5 . Send a link to the most complex database code you have written


-- Create Database
CREATE DATABASE student_db;

USE student_db;


-- Create Students Table
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    city VARCHAR(50)
);


-- Create Courses Table
CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(50) NOT NULL
);


-- Create Enrollment Table
CREATE TABLE enrollment (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    score INT CHECK (score >= 0 AND score <= 100),

    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);


-- Insert Students
INSERT INTO students (student_id, name, email, city)
VALUES
(1, 'Rahul', 'rahul@gmail.com', 'Udaipur'),
(2, 'Priya', 'priya@gmail.com', 'Jaipur'),
(3, 'Aman', 'aman@gmail.com', 'Delhi'),
(4, 'Neha', 'neha@gmail.com', 'Mumbai');


-- Insert Courses
INSERT INTO courses (course_id, course_name)
VALUES
(101, 'Python'),
(102, 'SQL'),
(103, 'Machine Learning');


-- Insert Enrollment
INSERT INTO enrollment
(enrollment_id, student_id, course_id, score)
VALUES
(1, 1, 101, 85),
(2, 1, 102, 90),
(3, 2, 101, 95),
(4, 2, 103, 88),
(5, 3, 102, 75),
(6, 4, 103, 92);


-- INNER JOIN
SELECT
    s.name,
    c.course_name,
    e.score
FROM students s
INNER JOIN enrollment e
    ON s.student_id = e.student_id
INNER JOIN courses c
    ON e.course_id = c.course_id;


-- Students scoring above 80
SELECT
    s.name,
    c.course_name,
    e.score
FROM students s
JOIN enrollment e
    ON s.student_id = e.student_id
JOIN courses c
    ON e.course_id = c.course_id
WHERE e.score > 80
ORDER BY e.score DESC;


-- Average score of each student
SELECT
    s.name,
    AVG(e.score) AS average_score
FROM students s
JOIN enrollment e
    ON s.student_id = e.student_id
GROUP BY s.student_id, s.name;