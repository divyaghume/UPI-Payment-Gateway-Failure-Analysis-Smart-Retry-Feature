SELECT TOP 10 *
FROM upi_transactions;

SELECT COUNT(*) AS total_transactions
FROM upi_transactions;

SELECT
    status,
    COUNT(*) AS transaction_count
FROM upi_transactions
GROUP BY status;


SELECT
    failure_reason,
    COUNT(*) AS failures
FROM upi_transactions
WHERE status = 'Failed'
GROUP BY failure_reason
ORDER BY failures DESC;

SELECT
    bank,
    COUNT(*) AS failures
FROM upi_transactions
WHERE status='Failed'
GROUP BY bank
ORDER BY failures DESC;

SELECT
COUNT(*) AS retryable_failures
FROM upi_transactions
WHERE failure_reason IN
(
'Timeout',
'Network Error',
'Bank Busy'
);