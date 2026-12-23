CREATE DATABASE student_db;

USE student_db;

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100),
    age INT,
    gender VARCHAR(10),
    phone VARCHAR(15),
    email VARCHAR(100),
    city VARCHAR(50)
);

INSERT INTO students VALUES
(1,'Sai',22,'Male','9876543210','sai@gmail.com','Ongole'),
(2,'Ravi',23,'Male','9876543211','ravi@gmail.com','Hyderabad'),
(3,'Priya',21,'Female','9876543212','priya@gmail.com','Vijayawada');

SELECT * FROM students;