USE money_tracker;


-- US 1: Display all recorded transactions
SELECT * FROM transactions;


-- US 2: Display only income transactions
SELECT * FROM transactions;
WHERE type = 'income';


-- US 3: Display only expense transactions
SELECT * FROM transactions;
WHERE type = 'expense';


-- US 4: Display transactions with an amount greater than 500DH
SELECT * FROM transactions
WHERE amount > 500;


-- US 5: Display transactions between two dates
SELECT * FROM transactions
WHERE transaction_date BETWEEN '2026-01-01' AND '2026-02-28'


-- US 6: Search for transactions belonging to a specific category
SELECT * FROM transactions
WHERE category_id = 2;


-- US 7: Search for transactions containing a specific word
SELECT * FROM transactions
WHERE description LIKE '%Grocery%'


-- US 8: Display transactions sorted by date or by amount

-- Sorted by date (oldest to newest)
SELECT * FROM transactions
ORDER BY transaction_date ASC;

-- Sorted by date (newest to oldest)
SELECT * FROM transactions
ORDER BY transaction_date DESC;

-- Sorted by amount (lowest to highest)
SELECT * FROM transactions
ORDER BY amount ASC;

-- Sorted by amount (highest to lowest)
SELECT * FROM transactions
ORDER BY amount DESC;


-- US 9: Display the 5 transactions with the highest amounts
SELECT * FROM transactions
ORDER BY amount DESC
LIMIT 5;


-- US 10: Display the 10 latest recorded transactions
SELECT * FROM transactions
ORDER BY id DESC
LIMIT 10;


-- US 11: Calculate the total income
SELECT SUM(type) FROM transactions
WHERE type = 'income';

-- US 12: Calculate the total expenses
SELECT SUM(type) FROM transactions
WHERE type = 'expense';

-- US 13: Calculate current balance
SELECT SUM(IF(type = 'income', amount , -amount)) AS current_balance FROM transactions;

-- US 14: Calculate total number of transactions
SELECT COUNT(*) FROM transactions;

-- US 15: Calculate average number of expenses
SELECT AVG(IF(type = 'expense', amount, NULL)) AS avg_expense FROM transactions;

-- US 16: Identifying the highest expense
SELECT MAX(IF(type = 'expense', amount, NULL)) AS max_expense FROM transactions;

-- US 17: Identifying the lowest expense
SELECT MIN(IF(type = 'expense', amount, NULL)) AS max_expense FROM transactions;

-- US 18: Calculating a specific month's total expenses
SELECT SUM(IF(type = 'expense', amount, NULL)) AS jan_total_expenses FROM transactions
WHERE MONTH(transaction_date) = 1 
AND YEAR(transaction_date) = 2026;

-- US 19: Calculating a specific month's total income
SELECT SUM(IF(type = 'income', amount, NULL)) AS jan_total_expenses FROM transactions
WHERE MONTH(transaction_date) = 1 
AND YEAR(transaction_date) = 2026;