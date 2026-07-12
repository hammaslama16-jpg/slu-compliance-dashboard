-- ============================================
-- COMPLIANCE METRICS - RUN ALL IN SUPABASE SQL EDITOR
-- ============================================

-- M1 - Total Eligible Applications
SELECT COUNT(DISTINCT reference_id) AS total_applications FROM connect_data;

-- M2 - I-20 Issuance Rate (Eligibility Rate)
SELECT 
    COUNT(CASE WHEN i20_status = 'Yes' THEN 1 END) AS i20_issued,
    COUNT(*) AS total_records,
    ROUND(COUNT(CASE WHEN i20_status = 'Yes' THEN 1 END) * 100.0 / COUNT(*), 2) AS i20_rate_pct
FROM connect_data;

-- M3 - Eligibility by Country of Citizenship (Top 15)
SELECT 
    country_of_citizenship, 
    COUNT(*) AS students, 
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(), 2) AS pct_of_total
FROM "SEVIS"
GROUP BY country_of_citizenship
ORDER BY students DESC
LIMIT 15;

-- M4 - Eligibility by Education Level
SELECT 
    Education_Level, 
    COUNT(*) AS count
FROM "SEVIS"
GROUP BY Education_Level
ORDER BY count DESC;

-- M5 - Overall Document Completion (Deposit + I-20)
SELECT 
    COUNT(CASE WHEN deposit_status = 'Yes' THEN 1 END) AS deposits_paid,
    COUNT(CASE WHEN i20_status = 'Yes' THEN 1 END) AS i20_issued,
    COUNT(*) AS total,
    ROUND(COUNT(CASE WHEN deposit_status='Yes' THEN 1 END)*100.0/COUNT(*),2) AS deposit_rate_pct,
    ROUND(COUNT(CASE WHEN i20_status='Yes' THEN 1 END)*100.0/COUNT(*),2) AS i20_rate_pct
FROM connect_data;

-- M6 - Deposit vs I-20 Correlation (Critical Predictor)
SELECT 
    deposit_status,
    COUNT(CASE WHEN i20_status='Yes' THEN 1 END) AS i20_yes,
    COUNT(*) AS total,
    ROUND(COUNT(CASE WHEN i20_status='Yes' THEN 1 END)*100.0/COUNT(*),2) AS i20_rate
FROM connect_data
GROUP BY deposit_status;

-- M7 - Assigned vs Unassigned Staff Coverage
SELECT 
    COUNT(CASE WHEN assigned IS NOT NULL AND assigned != 'NULL' THEN 1 END) AS assigned_records,
    COUNT(CASE WHEN assigned IS NULL OR assigned = 'NULL' THEN 1 END) AS unassigned_records,
    ROUND(COUNT(CASE WHEN assigned IS NULL OR assigned = 'NULL' THEN 1 END)*100.0/COUNT(*),2) AS unassigned_pct
FROM connect_data;

-- M8 - Overall I-901 Fee Payment Rate
SELECT 
    COUNT(CASE WHEN "I_901_Transaction_Type" = 'Payment' THEN 1 END) AS paid,
    COUNT(*) AS total,
    ROUND(COUNT(CASE WHEN "I_901_Transaction_Type" = 'Payment' THEN 1 END)*100.0/COUNT(*),2) AS payment_rate_pct
FROM "SEVIS";

-- M9 - Fee Payment Rate by Education Level
SELECT 
    Education_Level,
    COUNT(CASE WHEN "I_901_Transaction_Type" = 'Payment' THEN 1 END) AS paid,
    COUNT(*) AS total,
    ROUND(COUNT(CASE WHEN "I_901_Transaction_Type" = 'Payment' THEN 1 END)*100.0/COUNT(*),2) AS payment_rate
FROM "SEVIS"
GROUP BY Education_Level
ORDER BY payment_rate DESC;

-- M10 - Students with Zero Documented Funding (Risk Cluster)
SELECT 
    COUNT(CASE WHEN 
        (COALESCE(CAST(NULLIF("Student_Personal_Funds", 'NULL') AS DECIMAL),0) + 
         COALESCE(CAST(NULLIF("Funds_From_This_School", 'NULL') AS DECIMAL),0) + 
         COALESCE(CAST(NULLIF("Funds_From_Other_Sources", 'NULL') AS DECIMAL),0)) = 0 
    THEN 1 END) AS zero_funding,
    COUNT(*) AS total,
    ROUND(COUNT(CASE WHEN 
        (COALESCE(CAST(NULLIF("Student_Personal_Funds", 'NULL') AS DECIMAL),0) + 
         COALESCE(CAST(NULLIF("Funds_From_This_School", 'NULL') AS DECIMAL),0) + 
         COALESCE(CAST(NULLIF("Funds_From_Other_Sources", 'NULL') AS DECIMAL),0)) = 0 
    THEN 1 END)*100.0/COUNT(*),2) AS pct_at_risk
FROM "SEVIS";

-- ============================================
-- CONNECT QUERIES (Stage A.3 from the guide)
-- ============================================

-- Connect-1: Document Completion (label screenshot "Connect-1")
SELECT
    COUNT(CASE WHEN deposit_status = 'Yes' THEN 1 END) AS deposits_paid,
    COUNT(CASE WHEN i20_status = 'Yes' THEN 1 END) AS i20_issued,
    COUNT(*) AS total,
    ROUND(COUNT(CASE WHEN deposit_status='Yes' THEN 1 END)*100.0/COUNT(*),2) AS deposit_rate_pct,
    ROUND(COUNT(CASE WHEN i20_status='Yes' THEN 1 END)*100.0/COUNT(*),2) AS i20_rate_pct
FROM connect_data;

-- Connect-2: Deposit vs I-20 correlation (label "Connect-2")
SELECT
    deposit_status,
    COUNT(CASE WHEN i20_status='Yes' THEN 1 END) AS i20_yes,
    COUNT(*) AS total,
    ROUND(COUNT(CASE WHEN i20_status='Yes' THEN 1 END)*100.0/COUNT(*),2) AS i20_rate
FROM connect_data
GROUP BY deposit_status;

-- Connect-3: Staff assignment coverage (label "Connect-3")
SELECT
    COUNT(CASE WHEN assigned IS NOT NULL AND assigned != 'NULL' THEN 1 END) AS assigned_records,
    COUNT(CASE WHEN assigned IS NULL OR assigned = 'NULL' THEN 1 END) AS unassigned_records,
    ROUND(COUNT(CASE WHEN assigned IS NULL OR assigned = 'NULL' THEN 1 END)*100.0/COUNT(*),2) AS unassigned_pct
FROM connect_data;

-- Connect-4: Check if funding columns exist and their data type (label "Connect-4")
SELECT column_name, data_type
FROM information_schema.columns
WHERE table_name = 'sevis_data';
