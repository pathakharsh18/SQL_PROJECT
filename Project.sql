
CREATE DATABASE LibraryDB;
USE LibraryDB;


CREATE TABLE Books (
    BookID INT PRIMARY KEY,
    Title VARCHAR(100),
    Author VARCHAR(50),
    Genre VARCHAR(30),
    Price DECIMAL(6,2)
);


CREATE TABLE Members (
    MemberID INT PRIMARY KEY,
    Name VARCHAR(50),
    Email VARCHAR(50),
    JoinDate DATE
);

CREATE TABLE IssuedBooks (
    IssueID INT PRIMARY KEY,
    BookID INT,
    MemberID INT,
    IssueDate DATE,
    ReturnDate DATE,
    FOREIGN KEY (BookID) REFERENCES Books(BookID),
    FOREIGN KEY (MemberID) REFERENCES Members(MemberID)
);


INSERT INTO Books VALUES
(1, 'The Great Gatsby', 'F. Scott Fitzgerald', 'Fiction', 350.00),
(2, 'To Kill a Mockingbird', 'Harper Lee', 'Fiction', 299.00),
(3, '1984', 'George Orwell', 'Dystopian', 400.00);

INSERT INTO Members VALUES
(101, 'Rahul Sharma', 'rahul@example.com', '2024-05-10'),
(102, 'Priya Singh', 'priya@example.com', '2024-06-01');

INSERT INTO IssuedBooks VALUES
(1001, 1, 101, '2024-06-15', '2024-07-15'),
(1002, 3, 102, '2024-06-20', NULL);

SELECT * FROM Books;


SELECT ib.IssueID, b.Title, m.Name, ib.IssueDate, ib.ReturnDate
FROM IssuedBooks ib
JOIN Books b ON ib.BookID = b.BookID
JOIN Members m ON ib.MemberID = m.MemberID;

SELECT * FROM Books
WHERE BookID NOT IN (SELECT BookID FROM IssuedBooks);


SELECT COUNT(*) AS TotalMembers FROM Members;


UPDATE Books SET Price = 375.00 WHERE BookID = 1;
