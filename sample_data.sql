
CREATE TABLE Customers (
    CustomerID INTEGER PRIMARY KEY,
    CustomerName VARCHAR(80) NOT NULL,
    City VARCHAR(60) NOT NULL
);
-- This practice table allows an unknown customer to demonstrate unmatched joins.
CREATE TABLE Orders (
    OrderID INTEGER PRIMARY KEY,
    CustomerID INTEGER,
    OrderDate DATE NOT NULL,
    Amount DECIMAL(10,2) NOT NULL
);
CREATE TABLE Payments (
    PaymentID INTEGER PRIMARY KEY,
    CustomerID INTEGER NOT NULL REFERENCES Customers(CustomerID),
    Amount DECIMAL(10,2) NOT NULL
);

INSERT INTO Customers VALUES (1, 'Ira', 'Jaipur'), (2, 'Dev', 'Pune'), (3, 'Ama', 'Delhi');
INSERT INTO Orders VALUES
    (101, 1, '2024-01-10', 120), (102, 1, '2024-01-12', 80),
    (103, 2, '2024-01-13', 90), (104, 99, '2024-01-15', 40);
INSERT INTO Payments VALUES (1001, 1, 70), (1002, 1, 50), (1003, 3, 60);
