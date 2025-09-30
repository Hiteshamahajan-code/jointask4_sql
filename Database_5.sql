CREATE TABLE Members (
    member_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    join_date DATE NOT NULL
);

INSERT INTO Members (first_name, last_name, join_date) VALUES
('Akash', 'Bansal', '2022-01-15'),
('Shruti', 'Patel', '2023-05-20'),
('Karan', 'Mehta', '2022-11-01'),
('Nisha', 'Rao', '2024-03-10'),
('Vivek', 'Sharma', '2023-09-01'),
('Pooja', 'Verma', '2022-04-11'),
('Zoya', 'Khan', '2024-01-05'),
('Rohit', 'Sinha', '2023-10-25');

SELECT * FROM Members;

CREATE TABLE Loans (
    loan_id SERIAL PRIMARY KEY,
    book_title VARCHAR(100) NOT NULL,
    loan_date DATE NOT NULL,
    due_date DATE NOT NULL,
    member_id INT,
    FOREIGN KEY (member_id) REFERENCES Members(member_id)
);

INSERT INTO Loans (member_id, book_title, loan_date, due_date) VALUES
(3, 'The Great Gatsby', '2025-09-28', '2025-10-14'), 
(4, 'Sapiens: A Brief History', '2025-09-25', '2025-10-11'),
(8, 'The Alchemist', '2025-09-28', '2025-10-14'), 
(3, 'To Kill a Mockingbird', '2025-09-20', '2025-10-06'), 
(7, 'Educated: A Memoir', '2025-09-25', '2025-10-11'), 
(6, 'The Secret Garden', '2025-09-28', '2025-10-14'), 
(8, 'Norwegian Wood', '2025-09-27', '2025-10-13'),
(4, 'The Picture of Dorian Gray', '2025-09-20', '2025-10-06'); 

SELECT * FROM Loans;

SELECT
    M.first_name || ' ' || M.last_name AS Member_Name,
    L.book_title,
    L.loan_date,
    L.due_date
FROM Members AS M
INNER JOIN Loans AS L
ON M.member_id = L.member_id
ORDER BY L.loan_date DESC;