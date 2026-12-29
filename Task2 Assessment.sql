USE StudentManagement;
GO
--CREATE A TABLE COURSES
CREATE TABLE Courses(
id INT PRIMARY KEY,
name VARCHAR(15)
);

--INSERT A VALUES IN COURSES
INSERT INTO Courses(id,name)VALUES(101,'Python'),(102,'SQL'),(103,'Power BI'),(104,'Excel'),(105,'Tableau');

--TO DISPLAY THE COURSES TABLES
SELECT*FROM Courses;

--CREATE A TABLE ENROLLMENTS
CREATE TABLE Enrollments(
student_id INT,
course_id INT,
grade INT,
PRIMARY KEY(student_id,course_id),
FOREIGN KEY(student_id)REFERENCES Students(StudentID),
FOREIGN KEY(course_id)REFERENCES Courses(id)
);

--INSERT A VALUE IN ENROLLMENTS
INSERT INTO Enrollments (student_id, course_id, grade)
VALUES
(1, 101, 85),
(2, 101, 90),
(3, 101, 35),
(4, 102, 80),
(5, 102, 95),
(6, 102, 85),
(7, 103, 30),
(8, 103, 80),
(9, 103, 90),
(10, 104, 95);
INSERT INTO Enrollments (student_id, course_id, grade)
VALUES (10, 105, 88);

--TO DISPLAY A ENROLLMENTS TABLE
SELECT*FROM Enrollments;

--QUERY1:LIST ALL STUDENTS ENROLLED IN EACH COURSES:
SELECT E.student_id, S.Name AS StudentName, C.name AS CourseName FROM Enrollments E INNER JOIN Students S ON E.student_id = S.StudentID 
INNER JOIN Courses C ON E.course_id = C.id;

--QUERY2:FIND THE AVERAGE GRADE PER COURSE:
SELECT C.name AS CourseName, AVG(E.grade) AS AverageGrade FROM Enrollments E INNER JOIN Courses C ON E.course_id = C.id
GROUP BY C.id, C.name;

--QUERY3:FIND THE TOP3 STUDENTS OVERALL:
SELECT TOP 3  S.StudentID, S.Name AS StudentName, AVG(E.grade) AS AverageGrade FROM Students S INNER JOIN Enrollments E 
ON S.StudentID = E.student_id GROUP BY S.StudentID, S.Name ORDER BY AverageGrade DESC;

--QUERY4:COUNT STUDENTS WHO FAILED(GRADE<40):
SELECT COUNT(DISTINCT student_id) AS FailedStudents FROM Enrollments WHERE grade < 40;