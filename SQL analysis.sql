create database credit_risk;
use credit_risk;
show tables;
select * from credit_data;

-- 1. Portfolio Summary
SELECT 
    COUNT(*) AS total_loans,
    AVG(loan_amnt) AS avg_loan_amount,
    round(AVG(loan_int_rate),2) AS avg_interest_rate,
    SUM(loan_status) AS total_defaults,
    AVG(loan_status)*100 AS default_rate_pct
FROM credit_data;
-- total loans  Avg. amount    Avg. interesr rate      Total defaults    default rate %
-- 32574	     9588.0181	       11.01	           7107	             21.8180

-- 2.  Loan Data by Loan Grade
SELECT 
    loan_grade,
    COUNT(*) AS total_loans,
    AVG(loan_status)*100 AS default_rate_pct
FROM Credit_data
GROUP BY loan_grade
ORDER BY loan_grade; 
-- Loan Grade  Total loans    Default rate %
-- A	       10776	     9.9573
-- B	       10448	     16.2806
-- C	       6456	         20.7404
-- D	       3625	        59.0345
-- E	       964	        64.4191
-- F	      241	        70.5394
-- G	       64	         98.4375

-- 3. Default rate by Debt-to-income ratio
SELECT 
    CASE 
        WHEN dti_ratio <= 0.3 THEN 'Low'
        WHEN dti_ratio <= 0.6 THEN 'Medium'
        ELSE 'High'
    END AS dti_category,
    
    COUNT(*) AS total_loans,
    AVG(loan_status)*100 AS default_rate_pct

FROM credit_data
GROUP BY dti_category;

-- category  Total loans    Default rate % 
-- Low	      28559	        15.1721
-- Medium	   3963	        68.9629
-- High	        52	        78.8462



-- 4. Default rate by loan purpose 
SELECT 
    loan_intent,
    COUNT(*) AS total_loans,
    AVG(loan_status)*100 AS default_rate_pct
FROM Credit_data
GROUP BY loan_intent
ORDER BY default_rate_pct DESC;

-- loan intent        	      total loans   Default rate %
-- DEBTCONSOLIDATION	       5212 		28.5879
-- MEDICAL					   6071	 		26.7007
-- HOMEIMPROVEMENT				3605		26.1026
-- PERSONAL						5519		19.8768
-- EDUCATION					6451		17.2221
-- VENTURE						5716		14.8181

-- 5. Do borrowers with past defaults default again?
SELECT 
    cb_person_default_on_file,
    COUNT(*) AS total_borrowers,
    AVG(loan_status)*100 AS default_rate_pct
FROM credit_data
GROUP BY cb_person_default_on_file;

-- past default     total borrowers 	Default rate %
-- N				26830				18.3973
-- Y				5744				37.7960
