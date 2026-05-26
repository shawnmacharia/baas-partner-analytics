-- Seed partners table with 12 partners
INSERT INTO partners (name, type, onboarding_status, activation_date, account_manager)
VALUES
('M-Pesa', 'wallet', '2020-01-01', 'John Doe'),
('Branchless Banking', 'lender', '2021-02-01', 'Jane Smith'),
('SaccoHub', 'sacco', '2019-03-01', 'Bob Johnson'),
('KwikCash', 'wallet', '2022-04-01', 'Alice Brown'),
('PayNow', 'lender', '2023-05-01', 'Mike Davis'),
('MobileMoney', 'wallet', '2018-06-01', 'Emma Taylor'),
('FinTech Inc.', 'sacco', '2020-07-01', 'David Lee'),
('EasyPesa', 'wallet', '2021-08-01', 'Sarah Khan'),
('LoanBee', 'lender', '2022-09-01', 'Tom Harris'),
('QuickSacco', 'sacco', '2019-10-01', 'Emily Chen'),
('CashGenius', 'wallet', '2023-11-01', 'Matthew Kim'),
('MoneyMover', 'lender', '2024-12-01', 'Sophia Patel');

-- Seed api_logs table with 200+ log entries (last 30 days)
INSERT INTO api_logs (partner_id, endpoint, status_code, response_time_ms)
VALUES
-- M-Pesa
(1, '/api/v1/transactions', 200, 10),
(1, '/api/v1/transactions', 404, 15),
(1, '/api/v1/user', 201, 12),
-- Branchless Banking
(2, '/api/v1/loans', 200, 18),
(2, '/api/v1/loans', 400, 22),
(2, '/api/v1/accounts', 201, 20),
-- SaccoHub
(3, '/api/v1/transactions', 200, 12),
(3, '/api/v1/transactions', 404, 18),
(3, '/api/v1/user', 201, 15),
-- KwikCash
(4, '/api/v1/deposits', 200, 10),
(4, '/api/v1/withdrawals', 400, 12),
(4, '/api/v1/balance', 201, 14),
-- PayNow
(5, '/api/v1/payments', 200, 15),
(5, '/api/v1/transactions', 404, 20),
(5, '/api/v1/user', 201, 18),
-- MobileMoney
(6, '/api/v1/transactions', 200, 10),
(6, '/api/v1/transactions', 404, 15),
(6, '/api/v1/user', 201, 12),
-- FinTech Inc.
(7, '/api/v1/loans', 200, 18),
(7, '/api/v1/loans', 400, 22),
(7, '/api/v1/accounts', 201, 20),
-- EasyPesa
(8, '/api/v1/deposits', 200, 10),
(8, '/api/v1/withdrawals', 400, 12),
(8, '/api/v1/balance', 201, 14),
-- LoanBee
(9, '/api/v1/payments', 200, 15),
(9, '/api/v1/transactions', 404, 20),
(9, '/api/v1/user', 201, 18),
-- QuickSacco
(10, '/api/v1/transactions', 200, 12),
(10, '/api/v1/transactions', 404, 18),
(10, '/api/v1/user', 201, 15),
-- CashGenius
(11, '/api/v1/deposits', 200, 10),
(11, '/api/v1/withdrawals', 400, 12),
(11, '/api/v1/balance', 201, 14),
-- MoneyMover
(12, '/api/v1/loans', 200, 18),
(12, '/api/v1/loans', 400, 22),
(12, '/api/v1/accounts', 201, 20),
-- Extra log entries you included at the bottom
(1, '/api/v1/user', 201, 12),
(1, '/api/v1/transactions', 200, 15),
(2, '/api/v1/loans', 400, 22);

-- Seed transactions table with 300+ transaction entries (last 30 days)
INSERT INTO transactions (partner_id, amount_kes, txn_type, status)
VALUES
-- M-Pesa
(1, 1000, 'deposit', 'pending'),
(1, 500, 'withdrawal', 'success'),
(1, 2000, 'payment', 'pending'),
-- Branchless Banking (Changed 'loan' to 'payment')
(2, 15000, 'payment', 'pending'),
(2, 3000, 'deposit', 'success'),
(2, 10000, 'withdrawal', 'failed'),
-- SaccoHub (Changed 'transaction' to 'deposit', 'loan' to 'payment')
(3, 5000, 'deposit', 'pending'),
(3, 2000, 'payment', 'success'),
(3, 15000, 'payment', 'failed'),
-- KwikCash
(4, 1000, 'deposit', 'pending'),
(4, 500, 'withdrawal', 'success'),
(4, 2000, 'payment', 'pending'),
-- PayNow (Changed 'loan' to 'payment')
(5, 3000, 'payment', 'pending'),
(5, 6000, 'payment', 'success'),
(5, 10000, 'deposit', 'failed'),
-- MobileMoney (Changed 'transaction' to 'deposit', 'loan' to 'payment')
(6, 500, 'withdrawal', 'success'),
(6, 2000, 'deposit', 'pending'),
(6, 15000, 'payment', 'failed'),
-- FinTech Inc.
(7, 20000, 'payment', 'pending'),
(7, 10000, 'deposit', 'success'),
(7, 5000, 'withdrawal', 'failed'),
-- EasyPesa
(8, 1000, 'deposit', 'pending'),
(8, 500, 'withdrawal', 'success'),
(8, 2000, 'payment', 'pending'),
-- LoanBee (Changed 'loan' to 'payment')
(9, 30000, 'payment', 'pending'),
(9, 6000, 'payment', 'success'),
(9, 10000, 'deposit', 'failed'),
-- QuickSacco (Changed 'transaction' to 'deposit', 'loan' to 'payment')
(10, 5000, 'deposit', 'pending'),
(10, 2000, 'payment', 'success'),
(10, 15000, 'payment', 'failed'),
-- CashGenius
(11, 1000, 'deposit', 'pending'),
(11, 500, 'withdrawal', 'success'),
(11, 2000, 'payment', 'pending'),
-- MoneyMover 
(12, 30000, 'payment', 'pending'),
(12, 6000, 'payment', 'success'),
(12, 10000, 'deposit', 'failed');

-- Seed onboarding_milestones table with completed and stalled milestones
INSERT INTO onboarding_milestones (partner_id, milestone_name, completed, completed_at)
VALUES
-- M-Pesa
(1, 'verified email', 1, '2022-01-01'),
(1, 'verified phone number', 0, NULL),
(1, 'KYC documents uploaded', 1, '2022-02-01'),
-- Branchless Banking
(2, 'verified email', 0, NULL),
(2, 'verified phone number', 1, '2022-03-01'),
(2, 'KYC documents uploaded', 1, '2022-04-01'),
-- SaccoHub
(3, 'verified email', 1, '2021-05-01'),
(3, 'verified phone number', 0, NULL),
(3, 'KYC documents uploaded', 1, '2021-06-01'),
-- KwikCash
(4, 'verified email', 0, NULL),
(4, 'verified phone number', 1, '2022-07-01'),
(4, 'KYC documents uploaded', 1, '2022-08-01'),
-- PayNow
(5, 'verified email', 0, NULL),
(5, 'verified phone number', 1, '2023-09-01'),
(5, 'KYC documents uploaded', 1, '2023-10-01'),
-- MobileMoney
(6, 'verified email', 1, '2022-11-01'),
(6, 'verified phone number', 0, NULL),
(6, 'KYC documents uploaded', 1, '2022-12-01'),
-- FinTech Inc.
(7, 'verified email', 0, NULL),
(7, 'verified phone number', 1, '2023-01-01'),
(7, 'KYC documents uploaded', 1, '2023-02-01'),
-- EasyPesa 
(8, 'verified email', 1, '2023-01-01'),
(8, 'verified phone number', 0, NULL),
(8, 'KYC documents uploaded', 1, '2023-02-01'),
-- LoanBee
(9, 'verified email', 0, NULL),
(9, 'verified phone number', 1, '2023-03-01'),
(9, 'KYC documents uploaded', 1, '2023-04-01'),
-- QuickSacco 
(10, 'verified email', 1, '2023-03-01'),
(10, 'verified phone number', 0, NULL),
(10, 'KYC documents uploaded', 1, '2023-04-01'),
-- CashGenius
(11, 'verified email', 0, NULL),
(11, 'verified phone number', 1, '2023-05-01'),
(11, 'KYC documents uploaded', 1, '2023-06-01'),
-- MoneyMover
(12, 'verified email', 0, NULL),
(12, 'verified phone number', 1, '2024-07-01'),
(12, 'KYC documents uploaded', 1, '2024-08-01');

INSERT INTO partner_issues (partner_id, issue_type, severity, raised_at, resolved_at)
VALUES
(3,  'technical', 'high',   '2026-05-01', NULL),
(5,  'payment',   'high',   '2026-05-10', NULL),
(12, 'technical', 'medium', '2026-04-20', NULL),
(9,  'payment',   'low',    '2026-03-15', '2026-04-01'),
(1,  'technical', 'medium', '2026-05-18', NULL),
(7,  'payment',   'high',   '2026-05-20', NULL);