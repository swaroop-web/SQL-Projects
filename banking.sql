-- Customers Table
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    Name VARCHAR(100),
    City VARCHAR(50)
);

-- Accounts Table
CREATE TABLE Accounts (
    AccountID INT PRIMARY KEY,
    CustomerID INT,
    Balance DECIMAL(12,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- Transactions Table
CREATE TABLE Transactions (
    TransactionID INT PRIMARY KEY,
    AccountID INT,
    Amount DECIMAL(12,2),
    TransactionDate DATE,
    Type VARCHAR(10), -- 'Credit' or 'Debit'
    FOREIGN KEY (AccountID) REFERENCES Accounts(AccountID)
);

-- QUERIES

-- 1. Show balance of each customer
SELECT c.Name, a.AccountID, a.Balance
FROM Customers c
JOIN Accounts a ON c.CustomerID = a.CustomerID;

-- 2. Find transactions above 50,000
SELECT * FROM Transactions
WHERE Amount > 50000;

-- 3. Calculate total deposits of each account
SELECT AccountID, SUM(Amount) AS TotalDeposits
FROM Transactions
WHERE Type = 'Credit'
GROUP BY AccountID;
