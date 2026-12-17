USE money_tracker;


INSERT INTO categories (name, description)
VALUES
('Earnings', 'Salary and freelance earnings'),
('Food', 'Food and groceries'),
('Transport', 'Transportation expenses'),
('Housing', 'Rent and household expenses'),
('Health', 'Medical expenses'),
('Leisure', 'Entertainment and activities');


INSERT INTO transactions (amount, description, type, transaction_date, category_id)
VALUES
-- Month 1
(5000, 'Monthly salary', 'income', '2026-01-01', 1),
(250, 'Grocery shopping', 'expense', '2026-01-03', 2),
(50, 'Bus tickets', 'expense', '2026-01-05', 3),
(1500, 'Monthly rent', 'expense', '2026-01-07', 4),
(120, 'Pharmacy', 'expense', '2026-01-10', 5),
(200, 'Cinema', 'expense', '2026-01-15', 6),
(300, 'Restaurant', 'expense', '2026-01-20', 2),
(500, 'Freelance work', 'income', '2026-01-25', 1),
-- Month 2
(5000, 'Monthly salary', 'income', '2026-02-01', 1),
(180, 'Groceries', 'expense', '2026-02-03', 2),
(70, 'Taxi', 'expense', '2026-02-05', 3),
(1500, 'Monthly rent', 'expense', '2026-02-07', 4),
(90, 'Doctor appointment', 'expense', '2026-02-10', 5),
(150, 'Restaurant', 'expense', '2026-02-14', 2),
(65, 'Phone credit', 'expense', '2026-02-28', 3),
-- Month 3
(5000, 'Monthly salary', 'income', '2026-03-01', 1),
(300, 'Supermarket', 'expense', '2026-03-04', 2),
(60, 'Bus subscription', 'expense', '2026-03-06', 3),
(1500, 'Monthly rent', 'expense', '2026-03-07', 4),
(200, 'Medication', 'expense', '2026-03-12', 5),
(350, 'Concert tickets', 'expense', '2026-03-18', 6),
(600, 'Freelance project', 'income', '2026-03-22', 1),
(170, 'Groceries', 'expense', '2026-03-27', 2),
-- Month 4
(5000, 'Monthly salary', 'income', '2026-04-01', 1),
(250, 'Groceries', 'expense', '2026-04-04', 2),
(80, 'Taxi', 'expense', '2026-04-06', 3),
(1500, 'Monthly rent', 'expense', '2026-04-07', 4),
(100, 'Pharmacy', 'expense', '2026-04-12', 5),
(180, 'Restaurant', 'expense', '2026-04-18', 2),
(400, 'Freelance work', 'income', '2026-04-25', 1);


UPDATE transactions SET category_id = 6 WHERE id = 7;

DELETE FROM transactions WHERE id = 28;