use student_db;
CREATE TABLE students (
student_id INT PRIMARY KEY,
name VARCHAR(50),
age int
);
CREATE TABLE courses (
course_id INT PRIMARY KEY,
course_name VARCHAR(50)
);
CREATE TABLE enrollments (
student_id INT,
course_id INT,
FOREIGN KEY (student_id) REFERENCES students(student_id),
FOREIGN KEY (course_id) REFERENCES courses(course_id)
);
INSERT INTO students VALUES (1, 'ravi', 20);
INSERT INTO students VALUES (2, 'priya', 21);
INSERT INTO courses VALUES (101, 'math');
INSERT INTO courses VALUES (102, 'science');
INSERT INTO enrollments VALUES (1, 101);
INSERT INTO enrollments VALUES (2, 102);
SELECT * FROM students;
SELECT s.name,c.course_name FROM students s
JOIN enrollments e on s.student_id=e.student_id
JOIN courses c on e.course_id=c.course_id;
CREATE VIEW student_course_view AS SELECT s.name,c.course_name FROM students
JOIN enrollments e on s.student_id=e.student_id
JOIN courses c on e.course_id=c.course_id;









      
