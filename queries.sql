SELECT p.name, COUNT(t.txn_id) AS total_transactions
FROM partners p
JOIN transactions t ON p.partner_id = t.partner_id
GROUP BY p.name
ORDER BY total_transactions DESC;




SELECT TOP 5 p.name, SUM(t.amount_kes) AS total_amount_transferred
FROM partners p
JOIN transactions t ON p.partner_id = t.partner_id
GROUP BY p.name
ORDER BY total_amount_transferred DESC;




SELECT endpoint, AVG(response_time_ms) AS average_response_time
FROM api_logs
GROUP BY endpoint
ORDER BY average_response_time ASC;




SELECT txn_type, COUNT(txn_id) AS frequency
FROM transactions
GROUP BY txn_type
ORDER BY frequency DESC;



SELECT 
    p.name AS partner_name,
    COUNT(l.log_id) AS total_api_calls,
    SUM(CASE WHEN l.status_code >= 400 THEN 1 ELSE 0 END) AS total_errors,
    ROUND(CAST(SUM(CASE WHEN l.status_code >= 400 THEN 1 ELSE 0 END) AS FLOAT) / COUNT(l.log_id) * 100, 2) AS error_rate_percentage
FROM partners p
JOIN api_logs l ON p.partner_id = l.partner_id
GROUP BY p.name
ORDER BY error_rate_percentage DESC;



SELECT 
    p.name AS partner_name,
    SUM(CASE WHEN t.status = 'success' THEN t.amount_kes ELSE 0 END) AS successful_volume_kes,
    SUM(CASE WHEN t.status = 'failed' THEN t.amount_kes ELSE 0 END) AS failed_volume_kes,
    SUM(CASE WHEN t.status = 'pending' THEN t.amount_kes ELSE 0 END) AS pending_volume_kes,
    ROUND(CAST(SUM(CASE WHEN t.status = 'success' THEN 1 ELSE 0 END) AS FLOAT) / COUNT(t.txn_id) * 100, 2) AS txn_success_rate_percentage
FROM partners p
JOIN transactions t ON p.partner_id = t.partner_id
GROUP BY p.name
ORDER BY successful_volume_kes DESC;



SELECT 
    p.name AS partner_name,
    p.onboarding_status,
    COUNT(m.milestone_id) AS total_milestones,
    SUM(CAST(m.completed AS INT)) AS completed_milestones,
    ROUND(CAST(SUM(CAST(m.completed AS INT)) AS FLOAT) / COUNT(m.milestone_id) * 100, 2) AS onboarding_progress_percentage
FROM partners p
LEFT JOIN onboarding_milestones m ON p.partner_id = m.partner_id
GROUP BY p.name, p.onboarding_status
ORDER BY onboarding_progress_percentage ASC;




SELECT 
    p.account_manager,
    COUNT(i.issue_id) AS open_issues,
    SUM(CASE WHEN i.severity = 'high' THEN 1 ELSE 0 END) AS high_severity_issues,
    SUM(CASE WHEN i.severity = 'medium' THEN 1 ELSE 0 END) AS medium_severity_issues
FROM partners p
JOIN partner_issues i ON p.partner_id = i.partner_id
WHERE i.resolved_at IS NULL
GROUP BY p.account_manager
ORDER BY high_severity_issues DESC, open_issues DESC;


