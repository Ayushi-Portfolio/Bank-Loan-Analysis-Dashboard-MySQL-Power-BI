CREATE DATABASE Bank_loan_db;

USE  Bank_loan_db;

DESCRIBE financial_loan;

-- Change text to varchar datatype 

ALTER TABLE financial_loan
MODIFY emp_length varchar(50);

-- Change date datatype

UPDATE financial_loan
SET 
issue_date = STR_TO_DATE(issue_date, '%d-%m-%Y'),
last_credit_pull_date = STR_TO_DATE(last_credit_pull_date, '%d-%m-%Y'),
last_payment_date = STR_TO_DATE(last_payment_date, '%d-%m-%Y'),
next_payment_date = STR_TO_DATE(next_payment_date, '%d-%m-%Y');

ALTER TABLE financial_loan
MODIFY issue_date DATE,
MODIFY last_credit_pull_date DATE,
MODIFY last_payment_date DATE,
MODIFY next_payment_date DATE;

-- Total Loan Applications month wise 
-- last month loan

SELECT
COUNT(id) AS MTD_Total_loan_App
FROM financial_loan
WHERE MONTH(issue_date) = 12 AND YEAR(issue_date) = 2021;

-- PMTD total loan 

SELECT
COUNT(id) AS MTD_Total_loan_App
FROM financial_loan
WHERE MONTH(issue_date) = 11 AND YEAR(issue_date) = 2021;

-- MOM% Total Loan

SELECT 
((SELECT COUNT(id)
        FROM financial_loan
        WHERE MONTH(issue_date) = 12
        AND YEAR(issue_date) = 2021)
    -
    (SELECT COUNT(id)
        FROM financial_loan
        WHERE MONTH(issue_date) = 11
        AND YEAR(issue_date) = 2021))/
(SELECT COUNT(id)
    FROM financial_loan
    WHERE MONTH(issue_date) = 11
    AND YEAR(issue_date) = 2021)* 100 AS MoM_Percentage;


-- Total Funded Amount 

SELECT
CONCAT(ROUND(SUM(loan_amount)/1000000,2),'M') AS Total_loan_amount
FROM financial_loan;

-- MTD_Total_loan_amount

SELECT
CONCAT(ROUND(SUM(loan_amount)/1000000,2),'M') AS Total_loan_amount
FROM financial_loan
WHERE YEAR(issue_date) = 2021 AND MONTH(issue_date) = 12 ;


-- PMTD_Total_amt

SELECT
CONCAT(ROUND(SUM(loan_amount)/1000000,2),'M') AS PMTD_Total_amount
FROM financial_loan
WHERE YEAR(issue_date) = 2021 AND MONTH(issue_date) = 11;

-- MOM % Total_loan_amt

SELECT
ROUND(((SELECT
CONCAT(ROUND(SUM(loan_amount)/1000000,2),'M') AS Total_loan_amount
FROM financial_loan
WHERE YEAR(issue_date) = 2021 AND MONTH(issue_date) = 12) -
(SELECT
CONCAT(ROUND(SUM(loan_amount)/1000000,2),'M') AS PMTD_Total_amount
FROM financial_loan
WHERE YEAR(issue_date) = 2021 AND MONTH(issue_date) = 11)) /
(SELECT
CONCAT(ROUND(SUM(loan_amount)/1000000,2),'M') AS PMTD_Total_amount
FROM financial_loan
WHERE YEAR(issue_date) = 2021 AND MONTH(issue_date) = 11),2) *100 AS 'MOM%_Total_amt';

-- Total Amount Received

SELECT
CONCAT(ROUND(SUM(total_payment)/1000000,2),'M') AS Total_rec_amt
FROM financial_loan;

-- MTD Total recvd amt

SELECT
CONCAT(ROUND(SUM(total_payment)/1000000,2),'M') AS Total_rec_amt
FROM financial_loan
WHERE MONTH(issue_date) =12;

-- PMTD total rcvd amt

SELECT
CONCAT(ROUND(SUM(total_payment)/1000000,2),'M') AS Total_rec_amt
FROM financial_loan
WHERE MONTH(issue_date) =11;

-- MOM% total recvd amt 
SELECT
ROUND(((SELECT
CONCAT(ROUND(SUM(total_payment)/1000000,2),'M') AS Total_rec_amt
FROM financial_loan
WHERE MONTH(issue_date) =12)-
(SELECT
CONCAT(ROUND(SUM(total_payment)/1000000,2),'M') AS Total_rec_amt
FROM financial_loan
WHERE MONTH(issue_date) =11))/
(SELECT
CONCAT(ROUND(SUM(total_payment)/1000000,2),'M') AS Total_rec_amt
FROM financial_loan
WHERE MONTH(issue_date) =11),2)*100 AS 'MOM%_Total_recd_amt';

-- Average Interest Rate

SELECT
ROUND(AVG(int_rate)*100,2) AS Avg_int_rate
FROM 
financial_loan;

-- MTD Avg int rate

SELECT
ROUND(AVG(int_rate)*100,2) AS Avg_int_rate
FROM 
financial_loan
WHERE MONTH(issue_date) = 12 AND YEAR(issue_date) =2021;

-- PMTD int rate

SELECT
ROUND(AVG(int_rate)*100,2) AS Avg_int_rate
FROM 
financial_loan
WHERE MONTH(issue_date) = 11 AND YEAR(issue_date) =2021;

-- MOM% avg int rate

SELECT 
ROUND(((SELECT
ROUND(AVG(int_rate)*100,2) AS Avg_int_rate
FROM 
financial_loan
WHERE MONTH(issue_date) = 12 AND YEAR(issue_date) =2021) - 
(SELECT
ROUND(AVG(int_rate)*100,2) AS Avg_int_rate
FROM 
financial_loan
WHERE MONTH(issue_date) = 11 AND YEAR(issue_date) =2021)) /
(SELECT
ROUND(AVG(int_rate)*100,2) AS Avg_int_rate
FROM 
financial_loan
WHERE MONTH(issue_date) = 11 AND YEAR(issue_date) =2021) *100,2) AS 'MOM%_AVG_Int_rte';

-- AVG DTI RATIO

SELECT
ROUND(AVG(dti)*100,2) AS Avg_DTI_ratio
FROM 
financial_loan;

-- MTD AVG int DTI ratio

SELECT
ROUND(AVG(dti)*100,2) AS Avg_DTI_ratio
FROM 
financial_loan
WHERE MONTH(issue_date) =12 AND YEAR(issue_date) = 2021;


-- PMTD AVG int DTI ratio

SELECT
ROUND(AVG(dti)*100,2) AS Avg_DTI_ratio
FROM 
financial_loan
WHERE MONTH(issue_date) =11 AND YEAR(issue_date) = 2021;

-- MOM% DTI Ratio

SELECT 
ROUND(((SELECT
ROUND(AVG(dti)*100,2) AS Avg_DTI_ratio
FROM 
financial_loan
WHERE MONTH(issue_date) =12 AND YEAR(issue_date) = 2021) - 
(SELECT
ROUND(AVG(dti)*100,2) AS Avg_DTI_ratio
FROM 
financial_loan
WHERE MONTH(issue_date) =11 AND YEAR(issue_date) = 2021)) /
(SELECT
ROUND(AVG(dti)*100,2) AS Avg_DTI_ratio
FROM 
financial_loan
WHERE MONTH(issue_date) =11 AND YEAR(issue_date) = 2021)*100 ,2) AS 'MOM%_DTI_ratio';

-- Good Loan Applications

SELECT 
CONCAT(ROUND(COUNT(*)/1000,2),'K') AS Total_app
from
financial_loan
where loan_status ='Fully Paid' OR loan_status = 'Current';

-- Good Loan Applications Percentage

WITH Good_loan_app AS 
(SELECT 
COUNT(*) AS Total_Good_app
from
financial_loan
where loan_status ='Fully Paid' OR loan_status = 'Current'),

TOTAL_APP AS 
(SELECT COUNT(*) AS Total
FROM financial_loan)

SELECT 
ROUND((gla.Total_Good_app *100 / ta.Total),2) AS 'Good_loan_app%'
FROM Good_loan_app gla
CROSS JOIN TOTAL_APP ta;

-- Good Loan Funded Amount

SELECT
CONCAT(ROUND(SUM(loan_amount)/1000000,1),'M') as total_good_amt
from financial_loan
where loan_status ='Fully Paid' OR loan_status = 'Current';

-- Good Loan Total Received Amount

SELECT
CONCAT(ROUND(SUM(total_payment)/1000000,1),'M') as total_good_rcvd_amt
from financial_loan
where loan_status ='Fully Paid' OR loan_status = 'Current';

-- Bad Loan Application Percentage

SELECT 
ROUND((COUNT(CASE WHEN loan_status = 'Charged Off' THEN id end)*100)/COUNT(id),1) AS Bad_loan_app_per
from
financial_loan;

-- Bad Loan Applications

SELECT
CONCAT(ROUND(COUNT(id)/1000,1),'K') AS Total_bad_loan
from financial_loan
where loan_status = 'Charged Off';

-- Bad Loan Funded Amount

SELECT 
CONCAT(ROUND(SUM(loan_amount)/1000000,1),'M') AS Total_bad_loan
from
financial_loan
where loan_status = 'Charged Off';

-- Bad Loan Total Received Amount

SELECT 
CONCAT(ROUND(SUM(total_payment)/1000000,1),'M') AS Total_bad_loan
from
financial_loan
where loan_status = 'Charged Off';

-- Loan Status Grid View

SELECT 
loan_status,
CONCAT(ROUND(COUNT(ID)/1000,1),'K') AS Total_loan_app,
CONCAT(ROUND(SUM(loan_amount)/1000000,1),'M') AS Total_loan_amt,
CONCAT(ROUND(SUM(total_payment)/1000000,1),'M') AS Total_rcvd_amt,
ROUND(AVG(int_rate)*100,1) AS Avg_int_rate,
ROUND(AVG(dti)*100,1) AS Avg_DTI_ratio
FROM
financial_loan
GROUP BY loan_status;

SELECT 
loan_status,
CONCAT(ROUND(SUM(loan_amount)/1000000,1),'M') AS Total_loan_amt,
CONCAT(ROUND(SUM(total_payment)/1000000,1),'M') AS Total_rcvd_amt
FROM
financial_loan
WHERE MONTH(issue_date) =12
GROUP BY loan_status;

-- Monthly Trends by Issue Date 

SELECT 
MONTHNAME(issue_date),
CONCAT(ROUND(COUNT(ID)/1000,1),'K') AS Total_loan_app,
CONCAT(ROUND(SUM(loan_amount)/1000000,1),'M') AS Total_loan_amt,
CONCAT(ROUND(SUM(total_payment)/1000000,1),'M') AS Total_rcvd_amt
from
financial_loan
GROUP BY MONTH(issue_date),MONTHNAME(issue_date)
ORDER BY MONTH(issue_date);

-- Regional Analysis by State

SELECT 
address_state,
CONCAT(ROUND(COUNT(ID)/1000,1),'K') AS Total_loan_app,
CONCAT(ROUND(SUM(loan_amount)/1000000,1),'M') AS Total_loan_amt,
CONCAT(ROUND(SUM(total_payment)/1000000,1),'M') AS Total_rcvd_amt
FROM 
financial_loan
GROUP BY address_state
ORDER BY address_state;

-- Loan Term Analysis 
SELECT 
term,
CONCAT(ROUND(COUNT(ID)/1000,1),'K') AS Total_loan_app,
CONCAT(ROUND(SUM(loan_amount)/1000000,1),' M') AS Total_loan_amt,
CONCAT(ROUND(SUM(total_payment)/1000000,1),' M') AS Total_rcvd_amt
FROM 
financial_loan
GROUP BY term
ORDER BY term;

-- Employee Length Analysis 

SELECT 
emp_length,
CONCAT(ROUND(COUNT(ID)/1000,1),'K') AS Total_loan_app,
CONCAT(ROUND(SUM(loan_amount)/1000000,1),' M') AS Total_loan_amt,
CONCAT(ROUND(SUM(total_payment)/1000000,1),' M') AS Total_rcvd_amt
FROM 
financial_loan
GROUP BY emp_length
ORDER BY emp_length;

-- Loan Purpose Breakdown 
SELECT 
purpose,
CONCAT(ROUND(COUNT(ID)/1000,1),'K') AS Total_loan_app,
CONCAT(ROUND(SUM(loan_amount)/1000000,1),' M') AS Total_loan_amt,
CONCAT(ROUND(SUM(total_payment)/1000000,1),' M') AS Total_rcvd_amt
FROM 
financial_loan
GROUP BY purpose
ORDER BY purpose;

-- Home Ownership Analysis 

SELECT
home_ownership,
CONCAT(ROUND(COUNT(ID)/1000,1),'K') AS Total_loan_app,
CONCAT(ROUND(SUM(loan_amount)/1000000,1),' M') AS Total_loan_amt,
CONCAT(ROUND(SUM(total_payment)/1000000,1),' M') AS Total_rcvd_amt
FROM 
financial_loan
GROUP BY home_ownership
ORDER BY home_ownership;
