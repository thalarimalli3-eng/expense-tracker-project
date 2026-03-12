
-- Expense Tracker SQL Schema

CREATE TABLE users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50),
    email VARCHAR(100),
    password VARCHAR(255)
);

CREATE TABLE transactions (
    transaction_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    description VARCHAR(255),
    amount DECIMAL(10,2),
    transaction_type VARCHAR(10),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- Monthly Summary Report

SELECT 
    DATE_FORMAT(created_at, '%Y-%m') AS month,
    SUM(CASE WHEN amount > 0 THEN amount ELSE 0 END) AS total_income,
    SUM(CASE WHEN amount < 0 THEN amount ELSE 0 END) AS total_expense
FROM transactions
GROUP BY month
ORDER BY month DESC;
