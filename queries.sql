-- ============================================================
-- Credit Risk & Customer Activation Analysis
-- SQL Queries
-- Engine: SQLite | GUI: DB Browser for SQLite
-- Tables: Credit_Applications, Credit_Risk (joined on ACCOUNT_NO)
-- ============================================================

-- ------------------------------------------------------------
-- Question 1A: Monthly activation rate by credit class
-- ------------------------------------------------------------
SELECT
    1.0 * COUNT(CASE WHEN START_MONTH IS NOT NULL THEN 1 END)
        / COUNT(Credit_Applications.ACCOUNT_NO) AS activation_rate,
    FIRST_CREDIT_CBASS,
    CREATE_MONTH
FROM Credit_Applications
JOIN Credit_Risk
    ON Credit_Applications.ACCOUNT_NO = Credit_Risk.ACCOUNT_NO
GROUP BY CREATE_MONTH, FIRST_CREDIT_CBASS;

-- ------------------------------------------------------------
-- Question 1B: Overall monthly activation trend
-- ------------------------------------------------------------
SELECT
    1.0 * COUNT(CASE WHEN START_MONTH IS NOT NULL THEN 1 END)
        / COUNT(Credit_Applications.ACCOUNT_NO) AS activation_rate,
    CREATE_MONTH
FROM Credit_Applications
JOIN Credit_Risk
    ON Credit_Applications.ACCOUNT_NO = Credit_Risk.ACCOUNT_NO
GROUP BY CREATE_MONTH
ORDER BY CREATE_MONTH ASC;

-- ------------------------------------------------------------
-- Question 2: Activation rate by credit class
-- (Used to identify which credit class underperforms)
-- ------------------------------------------------------------
SELECT
    FIRST_CREDIT_CBASS,
    1.0 * COUNT(CASE WHEN START_MONTH IS NOT NULL THEN 1 END)
        / COUNT(Credit_Applications.ACCOUNT_NO) AS activation_rate
FROM Credit_Applications
JOIN Credit_Risk
    ON Credit_Applications.ACCOUNT_NO = Credit_Risk.ACCOUNT_NO
GROUP BY FIRST_CREDIT_CBASS
ORDER BY FIRST_CREDIT_CBASS ASC;

-- ------------------------------------------------------------
-- Question 3: Activation rate by province
-- (Used to flag risk-prone regions)
-- ------------------------------------------------------------
SELECT
    1.0 * COUNT(CASE WHEN START_MONTH IS NOT NULL THEN 1 END)
        / COUNT(Credit_Applications.ACCOUNT_NO) * 100 AS activation_rate,
    ADR_PROVINCE
FROM Credit_Applications
JOIN Credit_Risk
    ON Credit_Applications.ACCOUNT_NO = Credit_Risk.ACCOUNT_NO
GROUP BY ADR_PROVINCE
ORDER BY activation_rate DESC;

-- ------------------------------------------------------------
-- Question 4A: Monthly application volume
-- ------------------------------------------------------------
SELECT
    COUNT(ACCOUNT_NO) AS number_of_applications,
    CREATE_MONTH
FROM Credit_Applications
GROUP BY CREATE_MONTH
ORDER BY CREATE_MONTH ASC;

-- ------------------------------------------------------------
-- Question 4B: Monthly activation rate (volume-based view,
-- used alongside 4A to build the forecast)
-- ------------------------------------------------------------
SELECT
    CREATE_MONTH,
    1.0 * COUNT(CASE WHEN START_MONTH IS NOT NULL THEN 1 END)
        / COUNT(Credit_Applications.ACCOUNT_NO) * 100 AS activation_rate
FROM Credit_Applications
JOIN Credit_Risk
    ON Credit_Applications.ACCOUNT_NO = Credit_Risk.ACCOUNT_NO
GROUP BY CREATE_MONTH
ORDER BY CREATE_MONTH ASC;

-- ------------------------------------------------------------
-- Question 5A-1: Average credit score by age group
-- ------------------------------------------------------------
SELECT
    AGE_GROUP,
    AVG(CREDIT_SCORE) AS avg_credit_score
FROM Credit_Applications
JOIN Credit_Risk
    ON Credit_Applications.ACCOUNT_NO = Credit_Risk.ACCOUNT_NO
WHERE CREDIT_SCORE IS NOT NULL
GROUP BY AGE_GROUP
ORDER BY avg_credit_score DESC;

-- ------------------------------------------------------------
-- Question 5A-2: Age group with the most approved applications
-- ------------------------------------------------------------
SELECT
    AGE_GROUP,
    COUNT(*) AS approved
FROM Credit_Applications
WHERE START_WEEK IS NOT NULL
GROUP BY AGE_GROUP
ORDER BY approved DESC;

-- ------------------------------------------------------------
-- Question 5B-1: Activation rate by channel type
-- (Used to assess which acquisition channel performs best)
-- ------------------------------------------------------------
SELECT
    ROUND(
        1.0 * COUNT(CASE WHEN START_MONTH IS NOT NULL THEN 1 END)
            / COUNT(Credit_Applications.ACCOUNT_NO) * 100,
        2
    ) AS activation_rate,
    CHANNEL_TYPE,
    COUNT(*) AS number_of_applications_per_channel
FROM Credit_Applications
JOIN Credit_Risk
    ON Credit_Applications.ACCOUNT_NO = Credit_Risk.ACCOUNT_NO
GROUP BY CHANNEL_TYPE
ORDER BY activation_rate DESC;

-- ------------------------------------------------------------
-- Question 5B-2: Channel type preference by province
-- ------------------------------------------------------------
SELECT
    ADR_PROVINCE,
    CHANNEL_TYPE,
    COUNT(*) AS number_of_applications_per_channel
FROM Credit_Applications
WHERE ADR_PROVINCE IN ('AB', 'QC', 'ON', 'BC')
GROUP BY ADR_PROVINCE, CHANNEL_TYPE
ORDER BY ADR_PROVINCE;

-- ------------------------------------------------------------
-- Question 5C: Credit class distribution by province
-- ------------------------------------------------------------
SELECT
    FIRST_CREDIT_CBASS,
    ADR_PROVINCE,
    COUNT(*) AS number_of_credit_class
FROM Credit_Applications
JOIN Credit_Risk
    ON Credit_Applications.ACCOUNT_NO = Credit_Risk.ACCOUNT_NO
WHERE ADR_PROVINCE IN ('AB', 'QC', 'ON', 'BC')
GROUP BY ADR_PROVINCE, FIRST_CREDIT_CBASS
ORDER BY ADR_PROVINCE, FIRST_CREDIT_CBASS ASC;
