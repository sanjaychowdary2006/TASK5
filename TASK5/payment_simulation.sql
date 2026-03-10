CREATE DATABASE PaymentSystem;
USE PaymentSystem;

-- Users Table
CREATE TABLE Users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    balance DECIMAL(10,2)
);

-- Merchants Table
CREATE TABLE Merchants (
    merchant_id INT PRIMARY KEY AUTO_INCREMENT,
    merchant_name VARCHAR(100),
    balance DECIMAL(10,2)
);

-- Insert Sample Data
INSERT INTO Users (name, balance) VALUES
('Sanju', 10000.00),
('Rahul', 5000.00);

INSERT INTO Merchants (merchant_name, balance) VALUES
('Amazon Store', 20000.00),
('Flipkart Store', 15000.00);

-- SUCCESSFUL TRANSACTION (COMMIT)
START TRANSACTION;

UPDATE Users 
SET balance = balance - 3000
WHERE user_id = 1 AND balance >= 3000;

UPDATE Merchants 
SET balance = balance + 3000
WHERE merchant_id = 1;

COMMIT;

-- FAILED TRANSACTION (ROLLBACK)
START TRANSACTION;

UPDATE Users 
SET balance = balance - 7000
WHERE user_id = 2 AND balance >= 7000;

ROLLBACK;

-- Check Final Balances
SELECT * FROM Users;
SELECT * FROM Merchants;