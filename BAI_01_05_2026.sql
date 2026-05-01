DROP DATABASE IF EXISTS edu_pro;
CREATE DATABASE edu_pro;
USE edu_pro;

-- Teachers
CREATE TABLE teachers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    salary DECIMAL(10,2) NOT NULL CHECK (salary >= 0)
);

-- Courses
CREATE TABLE courses (
    id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    teacher_id INT,
    credits INT CHECK (credits > 0),
    tuition_fee DECIMAL(10,2) CHECK (tuition_fee >= 0),
    FOREIGN KEY (teacher_id) REFERENCES teachers(id)
        ON DELETE SET NULL
);

-- Students
CREATE TABLE students (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    date_of_birth DATE,
    gender ENUM('Male','Female')
);

-- Enrollments
CREATE TABLE enrollments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    date DATE,
    score DECIMAL(5,2),
    FOREIGN KEY (student_id) REFERENCES students(id)
        ON DELETE CASCADE,
    FOREIGN KEY (course_id) REFERENCES courses(id)
        ON DELETE CASCADE
);

INSERT INTO teachers (full_name, salary) VALUES
('Nguyen Van A - IT', 1000),
('Tran Thi B - Math', 1200),
('Le Van C - IT', 1100);

INSERT INTO courses (course_name, teacher_id, credits, tuition_fee) VALUES
('SQL Basics', 1, 3, 500),
('Web Development', 1, 4, 700),
('Data Structures', 2, 3, 600),
('Linear Algebra', 2, 3, 550),
('Java Programming', 3, 4, 750),
('Python for Beginners', NULL, 3, 400); -- chưa có GV

INSERT INTO students (full_name, date_of_birth, gender) VALUES
('Student 1', '2005-01-01', 'Male'),
('Student 2', '2005-02-01', 'Female'),
('Student 3', '2005-03-01', 'Male'),
('Student 4', '2005-04-01', 'Female'),
('Student 5', '2005-05-01', 'Male'),
('Student 6', '2005-06-01', 'Female'),
('Student 7', '2005-07-01', 'Male'),
('Student 8', '2005-08-01', 'Female'),
('Student 9', '2005-09-01', 'Male'),
('Student 10', '2005-10-01', 'Female');

INSERT INTO enrollments (student_id, course_id, date, score) VALUES
(1,1,'2025-01-01',8.5),
(2,1,'2025-01-02',7.0),
(3,2,'2025-01-03',9.0),
(4,2,'2025-01-04',6.5),
(5,3,'2025-01-05',8.0),
(6,3,'2025-01-06',7.5),
(7,4,'2025-01-07',9.2),
(8,4,'2025-01-08',8.8),
(9,5,'2025-01-09',7.3),
(10,5,'2025-01-10',6.9),
(1,2,'2025-01-11',8.1),
(2,3,'2025-01-12',7.4),
(3,4,'2025-01-13',9.5),
(4,5,'2025-01-14',NULL), -- chưa thi
(5,6,'2025-01-15',NULL); -- chưa thi

UPDATE teachers
SET salary = salary * 1.1
WHERE full_name LIKE '%IT%';

