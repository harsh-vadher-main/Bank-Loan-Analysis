SELECT * FROM Bank_loan

SELECT COUNT(id) AS Total_Loan_Applications FROM Bank_loan

SELECT COUNT(id) AS MTD_Total_Loan_Applications FROM Bank_loan  --MONTH TO DATE APPLICATIONS
WHERE MONTH(issue_date) = 12 AND YEAR(issue_date) =2021

SELECT COUNT(id) AS PMTD_Total_Loan_Applications FROM Bank_loan
WHERE MONTH(issue_date) = 11 AND YEAR(issue_date) =2021   --PREVIOUS MONTH TO DATE APPLICATIONS

SELECT SUM(loan_amount) AS MTD_Total_Funded_Amount FROM Bank_loan -- TOTAL_LOAN_GIVEN_DATA
WHERE MONTH(issue_date) = 12 AND YEAR(issue_date) =2021

SELECT SUM(loan_amount) AS PMTD_Total_Funded_Amount FROM Bank_loan
WHERE MONTH(issue_date) = 11 AND YEAR(issue_date) =2021

SELECT SUM(total_payment) AS MTD_Total_Amount_Received FROM Bank_loan --TOTAL_AMOUNT_RECEIVED_BACK_TO_BANK
WHERE MONTH(issue_date) = 12 AND YEAR(issue_date) =2021

SELECT SUM(total_payment) AS PMTD_Total_Amount_Received FROM Bank_loan --TOTAL_AMOUNT_RECEIVED_BACK_TO_BANK_PREVIOUS_MONTH
WHERE MONTH(issue_date) = 11 AND YEAR(issue_date) =2021

SELECT ROUND(AVG(int_rate),4) * 100 AS MTD_AVG_INTEREST_RATE FROM Bank_loan --AVG_INTEREST_RATE
WHERE MONTH(issue_date) = 12 AND YEAR(issue_date) =2021

SELECT ROUND(AVG(dti),4) * 100 AS MTD_AVG_DTI FROM Bank_loan --AVG_INTEREST_RATE
WHERE MONTH(issue_date) = 12 AND YEAR(issue_date) =2021

SELECT ROUND(AVG(dti),4) * 100 AS PMTD_AVG_DTI FROM Bank_loan 
WHERE MONTH(issue_date) = 11 AND YEAR(issue_date) =2021


SELECT 
     (COUNT(CASE WHEN loan_status = 'Fully Paid' OR loan_status = 'Current' THEN id END) * 100)
	 /
	 COUNT(id) AS Good_Loan_Percentage
FROM Bank_loan  -- percentage of good loan holders


SELECT COUNT(id) AS Good_loan_Applications FROM Bank_loan  --good loan holders
WHERE loan_status = 'Fully Paid' OR loan_status = 'Current'

SELECT SUM(loan_amount) AS Good_loan_Funded_Amount FROM Bank_loan  --good loan funded amount
WHERE loan_status = 'Fully Paid' OR loan_status = 'Current'

SELECT SUM(total_payment) AS Good_loan_Payment_Amount FROM Bank_loan  --good loan payment amount
WHERE loan_status = 'Fully Paid' OR loan_status = 'Current'


SELECT 
     (COUNT(CASE WHEN loan_status = 'Charged off' THEN id END) * 100)
	 /
	 COUNT(id) AS Bad_Loan_Percentage
FROM Bank_loan  -- percentage of bad loan holders

SELECT COUNT(id) AS Bad_loan_Applications FROM Bank_loan  --bad loan holders
WHERE loan_status = 'Charged off'

SELECT SUM(loan_amount) AS Bad_loan_Funded_Amount FROM Bank_loan  --bad loan funded amount
WHERE loan_status = 'Charged off'

SELECT SUM(total_payment) AS Bad_loan_Payment_Amount FROM Bank_loan  --bad loan payment amount
WHERE loan_status = 'Charged off' 


SELECT 
      loan_status,
	  COUNT(id) AS Toal_Loan_Applications,
	  SUM(total_payment) AS Total_Amount_Received,
	  SUM(loan_amount) AS Total_Amount_Funded,
	  AVG(dti * 100) AS DTI,
	  AVG(int_rate * 100) AS Avg_Interest_Rate
    FROM
	  Bank_loan
	GROUP BY
	  loan_status


SELECT 
   loan_status,
   SUM(loan_amount) AS total_amount_funded,
   SUM(total_payment) AS total_amount_received
FROM Bank_loan
WHERE MONTH(issue_date) = 12
GROUP BY loan_status


SELECT 
    MONTH(issue_date)AS Month_Number,
	COUNT(id) AS TOTAL_LOAN_APPLICATIONS,
	SUM(loan_amount) AS Total_funded_amount,
	SUM(total_payment) AS Total_Payment_Received
FROM Bank_loan
GROUP BY MONTH(issue_date),DATENAME(MONTH,issue_date)
ORDER BY DATENAME(MONTH,issue_date)

SELECT 
    address_state,
	COUNT(id) AS TOTAL_LOAN_APPLICATIONS,
	SUM(loan_amount) AS Total_funded_amount,
	SUM(total_payment) AS Total_Payment_Received
FROM Bank_loan
GROUP BY address_state
ORDER BY COUNT(id) DESC


SELECT 
    term,
	COUNT(id) AS TOTAL_LOAN_APPLICATIONS,
	SUM(loan_amount) AS Total_funded_amount,
	SUM(total_payment) AS Total_Payment_Received
FROM Bank_loan
GROUP BY term
ORDER BY term

SELECT 
    emp_length,
	COUNT(id) AS TOTAL_LOAN_APPLICATIONS,
	SUM(loan_amount) AS Total_funded_amount,
	SUM(total_payment) AS Total_Payment_Received
FROM Bank_loan
GROUP BY emp_length
ORDER BY COUNT(id) DESC

SELECT 
    home_ownership,
	COUNT(id) AS TOTAL_LOAN_APPLICATIONS,
	SUM(loan_amount) AS Total_funded_amount,
	SUM(total_payment) AS Total_Payment_Received
FROM Bank_loan
WHERE grade = 'A' AND address_state = 'CA'
GROUP BY home_ownership
ORDER BY home_ownership





