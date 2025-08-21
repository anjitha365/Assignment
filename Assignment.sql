CREATE TABLE Students(
    StudentID INT Primary key,
    Name Varchar(50) NOT NULL,
    Age INT,check (age>=17),
    DepartmentID INT,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(50) NOT NULL,
    DepartmentID INT,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

--INSERTING
INSERT INTO Departments (DepartmentID, DepartmentName)
VALUES
(1, 'CSE'),
(2, 'ME'),
(3, 'EEE'),
(4, 'Civil'),
(5, 'ECE');

INSERT INTO Students (StudentID, Name, Age, DepartmentID)
VALUES
(1, 'John', 20, 1),
(2, 'Janu', 22, 2),
(3, 'Aruu', 19, 1),
(4, 'Banu', 21, 3),
(5, 'Charitha', 18, 5);

INSERT INTO Courses (CourseID, CourseName, DepartmentID)
VALUES
(1, 'DA', 1),
(2, 'Full stack', 2),
(3, 'SAP', 3),
(4, 'DS', 4),
(5, 'AI', 1);

SELECT * FROM Students
SELECT * FROM Departments
SELECT * FROM Courses

--WHERE OPERATORS
SELECT * FROM Students Where age >20;

SELECT C.* 
FROM Courses C 
JOIN Departments D ON C.DepartmentID = D.DepartmentID 
WHERE D.DepartmentName = 'CSE';

SELECT S.* 
FROM Students S 
JOIN Departments D ON S.DepartmentID = D.DepartmentID 
WHERE D.DepartmentName = 'ECE';


SELECT * FROM Students WHERE Age BETWEEN 18 AND 22;

--JOINS
SELECT S.Name, D.DepartmentName 
FROM Students S 
INNER JOIN Departments D ON S.DepartmentID = D.DepartmentID;

--LEFT JOIN
SELECT C.*, D.DepartmentName 
FROM Courses C 
LEFT JOIN Departments D ON C.DepartmentID = D.DepartmentID;

--RIGHT JOIN
SELECT S.*, C.CourseName 
FROM Students S 
RIGHT JOIN Courses C ON S.DepartmentID = C.DepartmentID;
