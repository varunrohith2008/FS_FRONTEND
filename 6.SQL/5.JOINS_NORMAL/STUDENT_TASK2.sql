CREATE DATABASE Student;
use Student;

-- Students Table

CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    student_name VARCHAR(100) NOT NULL
);

-- Courses Table

CREATE TABLE courses (
    Course_id INT PRIMARY KEY AUTO_INCREMENT,
    Course_name VARCHAR(100) NOT NULL,
    Teacher VARCHAR(100) NOT NULL
);

INSERT INTO students (student_name) VALUES
('Rahul Sharma'),
('Priya Patel'),
('Amit Kumar'),
('Sneha Singh'),
('Rajesh Verma');

INSERT INTO courses (Course_name, Teacher) VALUES
('Mathematics', 'Mr. Sharma'),
('Science', 'Ms. Gupta'),
('English', 'Mrs. Kapoor'),
('History', 'Mr. Singh'),
('Computer Science', 'Ms. Reddy');

SELECT * FROM students;