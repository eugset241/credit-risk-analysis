-- Credit Risk Prediction — PostgreSQL exploration queries
-- Assumes the imported table is named public.credit_data and contains
-- the renamed columns used in the notebooks.
-- Target convention: credit_risk = 0 (unfavorable), 1 (favorable).

-- 1. Dataset size
SELECT COUNT(*) AS row_count
FROM public.credit_data;

-- 2. Target distribution
SELECT
    credit_risk,
    COUNT(*) AS records,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS percentage
FROM public.credit_data
GROUP BY credit_risk
ORDER BY credit_risk;

-- 3. Missing-value check (integer-coded source table)
SELECT
    COUNT(*) FILTER (WHERE status IS NULL) AS status_missing,
    COUNT(*) FILTER (WHERE duration IS NULL) AS duration_missing,
    COUNT(*) FILTER (WHERE credit_history IS NULL) AS credit_history_missing,
    COUNT(*) FILTER (WHERE amount IS NULL) AS amount_missing,
    COUNT(*) FILTER (WHERE credit_risk IS NULL) AS target_missing
FROM public.credit_data;

-- 4. Average amount and duration by target class
SELECT
    credit_risk,
    ROUND(AVG(amount), 2) AS average_amount,
    ROUND(AVG(duration), 2) AS average_duration_months,
    ROUND(AVG(age), 2) AS average_age
FROM public.credit_data
GROUP BY credit_risk
ORDER BY credit_risk;

-- 5. Unfavorable-outcome rate by credit history
SELECT
    credit_history,
    COUNT(*) AS total_records,
    COUNT(*) FILTER (WHERE credit_risk = 0) AS unfavorable_records,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE credit_risk = 0) / COUNT(*),
        2
    ) AS unfavorable_rate_pct
FROM public.credit_data
GROUP BY credit_history
ORDER BY credit_history;

-- 6. Unfavorable-outcome rate by savings category
SELECT
    savings,
    COUNT(*) AS total_records,
    COUNT(*) FILTER (WHERE credit_risk = 0) AS unfavorable_records,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE credit_risk = 0) / COUNT(*),
        2
    ) AS unfavorable_rate_pct
FROM public.credit_data
GROUP BY savings
ORDER BY savings;

-- 7. Unfavorable-outcome rate by employment duration
SELECT
    employment_duration,
    COUNT(*) AS total_records,
    COUNT(*) FILTER (WHERE credit_risk = 0) AS unfavorable_records,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE credit_risk = 0) / COUNT(*),
        2
    ) AS unfavorable_rate_pct
FROM public.credit_data
GROUP BY employment_duration
ORDER BY employment_duration;

-- 8. Two-variable analysis: savings and employment duration
SELECT
    savings,
    employment_duration,
    COUNT(*) AS total_records,
    COUNT(*) FILTER (WHERE credit_risk = 0) AS unfavorable_records,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE credit_risk = 0) / COUNT(*),
        2
    ) AS unfavorable_rate_pct
FROM public.credit_data
GROUP BY savings, employment_duration
ORDER BY unfavorable_rate_pct DESC, total_records DESC;

-- 9. Large loan amounts by target class
SELECT
    credit_risk,
    COUNT(*) AS records_above_5000,
    ROUND(AVG(amount), 2) AS average_amount
FROM public.credit_data
WHERE amount > 5000
GROUP BY credit_risk
ORDER BY credit_risk;
