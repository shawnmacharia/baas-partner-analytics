CREATE TABLE partners (
    partner_id INT IDENTITY(1,1) PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    type VARCHAR(50) NOT NULL CHECK(type IN('wallet', 'lender', 'sacco')),
    onboarding_status VARCHAR(20) NOT NULL DEFAULT 'stalled',
    activation_date DATE,
    account_manager VARCHAR(50),
    CONSTRAINT check_onboarding_status CHECK (onboarding_status IN ('active', 'stalled'))
);

CREATE TABLE api_logs (
    log_id INT IDENTITY(1,1) PRIMARY KEY,
    partner_id INT NOT NULL REFERENCES partners(partner_id),
    endpoint VARCHAR(255) NOT NULL,
    status_code INT NOT NULL,
    response_time_ms INT NOT NULL,
    created_at DATETIME2 NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT check_status_code CHECK (status_code BETWEEN 200 AND 299)
);

CREATE TABLE transactions (
    txn_id INT IDENTITY(1,1) PRIMARY KEY,
    partner_id INT NOT NULL REFERENCES partners(partner_id),
    amount_kes BIGINT NOT NULL,
    txn_type VARCHAR(50) NOT NULL CHECK(txn_type IN ('deposit', 'withdrawal', 'payment')),
    status VARCHAR(20) NOT NULL DEFAULT 'pending',
    created_at DATETIME2 NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT check_status CHECK (status IN ('pending', 'success', 'failed'))
);

CREATE TABLE onboarding_milestones (
    milestone_id INT IDENTITY(1,1) PRIMARY KEY,
    partner_id INT NOT NULL REFERENCES partners(partner_id),
    milestone_name VARCHAR(255) NOT NULL,
    completed BIT NOT NULL DEFAULT 0,
    completed_at DATETIME2,
    CONSTRAINT check_completed CHECK (completed IN (0, 1))
);

CREATE TABLE partner_issues (
    issue_id INT IDENTITY(1,1) PRIMARY KEY,
    partner_id INT NOT NULL REFERENCES partners(partner_id),
    issue_type VARCHAR(50) NOT NULL CHECK(issue_type IN ('technical', 'payment')),
    severity VARCHAR(20) NOT NULL,
    raised_at DATETIME2 NOT NULL DEFAULT CURRENT_TIMESTAMP,
    resolved_at DATETIME2,
    CONSTRAINT check_severity CHECK (severity IN ('low', 'medium', 'high'))
);