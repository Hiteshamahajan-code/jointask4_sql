CREATE TABLE Departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(50) NOT NULL UNIQUE,
    head_of_dept VARCHAR(50)
);

INSERT INTO Departments (dept_name, head_of_dept) VALUES
('Computer Science', 'Dr. Anjali Verma'),
('Mechanical Engineering', 'Dr. Rahul Sharma'),
('Physics', 'Dr. Geeta Pillai'),
('English Literature', 'Dr. Suman Das');

SELECT * FROM Departments;

CREATE TABLE Professors (
    professor_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    hire_date DATE,
    department_id INT NOT NULL,
    FOREIGN KEY (department_id) REFERENCES Departments(dept_id)
);

INSERT INTO Professors (first_name, last_name, hire_date, department_id) VALUES
('Akash', 'Gupta', '2015-08-01', 1),   
('Priya', 'Mehta', '2018-06-15', 3),   
('Vijay', 'Yadav', '2010-01-20', 2),   
('Kiran', 'Rao', '2019-11-11', 4),      
('Sanjay', 'Kumar', '2016-03-05', 1),  
('Divya', 'Nair', '2020-09-01', 3),     
('Rohan', 'Tiwari', '2014-04-20', 1);  


SELECT * FROM Professors;

SELECT
    P.first_name || ' ' || P.last_name AS Professor_Name,
    P.hire_date,
    D.dept_name AS Department,
    D.head_of_dept
FROM Professors AS P
JOIN Departments AS D
ON P.department_id = D.dept_id;