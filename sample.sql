-- 1. CREATE DATABASE

CREATE DATABASE StudentDB;

USE StudentDB;


-- 2. CREATE STUDENTS TABLE

CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    department VARCHAR(30),
    age INT,
    city VARCHAR(30)
);


-- 3. CREATE MARKS TABLE

CREATE TABLE Marks (
    mark_id INT PRIMARY KEY,
    student_id INT,
    subject VARCHAR(30),
    marks INT,
    FOREIGN KEY (student_id) REFERENCES Students(student_id)
);


-- 4. INSERT STUDENT DETAILS

INSERT INTO Students VALUES
(1, 'Arun', 'CSE', 21, 'Chennai'),
(2, 'Bala', 'IT', 22, 'Madurai'),
(3, 'Kumar', 'CSE', 21, 'Chennai'),
(4, 'Ravi', 'ECE', 22, 'Trichy'),
(5, 'Ajay', 'IT', 21, 'Salem'),
(6, 'Vijay', 'CSE', 23, 'Chennai'),
(7, 'Ram', 'ECE', 22, 'Madurai'),
(8, 'Sanjay', 'IT', 21, 'Chennai');


-- 5. INSERT MARKS DETAILS

INSERT INTO Marks VALUES
(101, 1, 'Java', 85),
(102, 1, 'SQL', 90),
(103, 2, 'Java', 75),
(104, 2, 'SQL', 80),
(105, 3, 'Java', 95),
(106, 3, 'SQL', 88),
(107, 4, 'Java', 65),
(108, 4, 'SQL', 70),
(109, 5, 'Java', 80),
(110, 5, 'SQL', 85),
(111, 6, 'Java', 92),
(112, 6, 'SQL', 96),
(113, 7, 'Java', 60),
(114, 7, 'SQL', 75),
(115, 8, 'Java', 89),
(116, 8, 'SQL', 91);


-- 6. DISPLAY ALL STUDENTS

SELECT * FROM Students;


-- 7. DISPLAY CSE STUDENTS

SELECT * FROM Students
WHERE department = 'CSE';


-- 8. DISPLAY STUDENTS FROM CHENNAI

SELECT * FROM Students
WHERE city = 'Chennai';


-- 9. SORT STUDENTS BY AGE

SELECT * FROM Students
ORDER BY age ASC;


-- 10. FIND HIGHEST JAVA MARK

SELECT MAX(marks)
FROM Marks
WHERE subject = 'Java';


-- 11. FIND LOWEST JAVA MARK

SELECT MIN(marks)
FROM Marks
WHERE subject = 'Java';


-- 12. FIND AVERAGE SQL MARK

SELECT AVG(marks)
FROM Marks
WHERE subject = 'SQL';


-- 13. COUNT TOTAL STUDENTS

SELECT COUNT(*)
FROM Students;


-- 14. COUNT STUDENTS IN EACH DEPARTMENT

SELECT department, COUNT(*)
FROM Students
GROUP BY department;


-- 15. DISPLAY STUDENTS WHO SCORED ABOVE 80

SELECT *
FROM Marks
WHERE marks > 80;


-- 16. DISPLAY STUDENT NAMES WITH THEIR MARKS

SELECT Students.student_name,
       Marks.subject,
       Marks.marks
FROM Students
INNER JOIN Marks
ON Students.student_id = Marks.student_id;


-- 17. DISPLAY TOTAL MARKS OF EACH STUDENT

SELECT Students.student_name,
       SUM(Marks.marks) AS total_marks
FROM Students
INNER JOIN Marks
ON Students.student_id = Marks.student_id
GROUP BY Students.student_id, Students.student_name;


-- 18. DISPLAY AVERAGE MARKS OF EACH STUDENT

SELECT Students.student_name,
       AVG(Marks.marks) AS average_marks
FROM Students
INNER JOIN Marks
ON Students.student_id = Marks.student_id
GROUP BY Students.student_id, Students.student_name;


-- 19. FIND SECOND HIGHEST MARK

SELECT MAX(marks)
FROM Marks
WHERE marks < (
    SELECT MAX(marks)
    FROM Marks
);


-- 20. STUDENTS WHO SCORED ABOVE 80 IN BOTH SUBJECTS

SELECT Students.student_name
FROM Students
INNER JOIN Marks
ON Students.student_id = Marks.student_id
GROUP BY Students.student_id, Students.student_name
HAVING MIN(Marks.marks) > 80;


-- 21. FIND DEPARTMENT WITH MOST STUDENTS

SELECT department, COUNT(*) AS total_students
FROM Students
GROUP BY department
ORDER BY total_students DESC
LIMIT 1;


-- 22. UPDATE STUDENT CITY

UPDATE Students
SET city = 'Coimbatore'
WHERE student_id = 1;


-- 23. UPDATE STUDENT MARKS

UPDATE Marks
SET marks = 95
WHERE mark_id = 101;


-- 24. DELETE A STUDENT MARK RECORD

DELETE FROM Marks
WHERE mark_id = 107;


-- 25. CREATE STUDENT RESULT VIEW

CREATE VIEW StudentResults AS
SELECT Students.student_id,
       Students.student_name,
       SUM(Marks.marks) AS total_marks,
       AVG(Marks.marks) AS average_marks
FROM Students
INNER JOIN Marks
ON Students.student_id = Marks.student_id
GROUP BY Students.student_id, Students.student_name;


-- 26. DISPLAY STUDENT RESULT VIEW

SELECT * FROM StudentResults;


-- 27. FIND STUDENTS WHOSE MARKS ARE ABOVE THE AVERAGE

SELECT *
FROM Marks
WHERE marks > (
    SELECT AVG(marks)
    FROM Marks
);


-- 28. DISPLAY STUDENTS IN DESCENDING ORDER OF TOTAL MARKS

SELECT Students.student_name,
       SUM(Marks.marks) AS total_marks
FROM Students
INNER JOIN Marks
ON Students.student_id = Marks.student_id
GROUP BY Students.student_id, Students.student_name
ORDER BY total_marks DESC;


-- 29. DISPLAY STUDENTS WITH THEIR GRADES

SELECT Students.student_name,
       AVG(Marks.marks) AS average_marks,
       CASE
           WHEN AVG(Marks.marks) >= 90 THEN 'A'
           WHEN AVG(Marks.marks) >= 80 THEN 'B'
           WHEN AVG(Marks.marks) >= 70 THEN 'C'
           WHEN AVG(Marks.marks) >= 60 THEN 'D'
           ELSE 'F'
       END AS grade
FROM Students
INNER JOIN Marks
ON Students.student_id = Marks.student_id
GROUP BY Students.student_id, Students.student_name;


-- 30. FINAL STUDENT REPORT

SELECT Students.student_id,
       Students.student_name,
       Students.department,
       Students.city,
       SUM(Marks.marks) AS total_marks,
       ROUND(AVG(Marks.marks), 2) AS average_marks
FROM Students
INNER JOIN Marks
ON Students.student_id = Marks.student_id
GROUP BY Students.student_id,
         Students.student_name,
         Students.department,
         Students.city
ORDER BY total_marks DESC;
