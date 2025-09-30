CREATE TABLE Wards (
    WardID INT PRIMARY KEY,
    WardName VARCHAR(50) NOT NULL,
    Floor INT CHECK (Floor BETWEEN 1 AND 5),
    Capacity INT NOT NULL
);
 select * from wards
 
INSERT INTO Wards (WardID, WardName, Floor, Capacity) VALUES
(101, 'Emergency', 1, 15),
(202, 'Pediatrics', 2, 25),
(303, 'Surgery', 3, 30),
(404, 'Maternity', 4, 20);

SELECT * FROM Wards;

CREATE TABLE Nurses (
    NurseID SERIAL PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Shift VARCHAR(10) CHECK (Shift IN ('Day', 'Night')),
    WardID INT NOT NULL,
    FOREIGN KEY (WardID) REFERENCES Wards(WardID)
);

INSERT INTO Nurses (FirstName, LastName, Shift, WardID) VALUES
('Sunita', 'Reddy', 'Day', 101),
('Bimal', 'Singh', 'Night', 202),
('Jaya', 'Patel', 'Day', 303),
('Rohan', 'Mishra', 'Night', 404),
('Alia', 'Khan', 'Day', 101),
('Deepak', 'Gowda', 'Night', 303),
('Pooja', 'Verma', 'Day', 202),
('Zubin', 'Irani', 'Night', 101);

SELECT * FROM Nurses;

SELECT
    N.FirstName || ' ' || N.LastName AS Nurse_Full_Name,
    N.Shift,
    W.WardName,
    W.Floor
FROM Nurses AS N
JOIN Wards AS W
ON N.WardID = W.WardID;