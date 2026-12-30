--Display the table
select *
from FINANCIAL_LOAN;

--Checking column names and their repective data types and data lengths
select column_name,data_type,data_length
from USER_TAB_COLUMNS
where TABLE_NAME='FINANCIAL_LOAN';

--DASHBOARD 1

--Total Loan Aplications
select count(id) as Total_Loan_Applications
from FINANCIAL_LOAN;

--Month To Date Total Loan Aplications (Total loan aplications in a single month of a year)
select count(id) as MTD_Total_Loan_Applications
from FINANCIAL_LOAN
where extract(year from ISSUE_DATE)=2021 and extract(month from ISSUE_DATE)=12;


--Previous Month To Date Total Loan Aplications (Total loan aplications in the previous month of the year)
select count(id) as PMTD_Total_Loan_Applications
from FINANCIAL_LOAN
where extract(year from ISSUE_DATE)=2021 and extract(month from ISSUE_DATE)=11;

--Total Funded Amount
select sum(loan_amount) as Total_Funded_Amount
from FINANCIAL_LOAN;

--MTD_Total Funded Amount
select sum(loan_amount) as MTD_Total_Funded_Amount
from FINANCIAL_LOAN
WHERE EXTRACT(month from ISSUE_DATE)=12 and extract(year from ISSUE_DATE)=2021;

--PMTD_Total Funded Amount
select sum(loan_amount) as PMTD_Total_Funded_Amount
from FINANCIAL_LOAN
WHERE EXTRACT(month from ISSUE_DATE)=11 and extract(year from ISSUE_DATE)=2021;

--Total Amount Recieved
select sum(TOTAL_PAYMENT) as Total_Amount_Recieved
from FINANCIAL_LOAN;

--MTD_Total Amount Recieved
select sum(TOTAL_PAYMENT) as MTD_Total_Amount_Recieved
from FINANCIAL_LOAN
WHERE EXTRACT(month from ISSUE_DATE)=12 and extract(year from ISSUE_DATE)=2021;

--Average Interest Rate
select round(avg(int_rate) *100 ,2) as Avg_Interest_Rate
from FINANCIAL_LOAN;

--MTD Average Interest Rate
select round(avg(int_rate) *100 ,2) as MTD_Avg_Interest_Rate
from FINANCIAL_LOAN
where EXTRACT(month from ISSUE_DATE)=12 and EXTRACT(year from ISSUE_DATE)=2021;

--PMTD Average Interest Rate
select round(avg(int_rate) *100 ,2) as PMTD_Avg_Interest_Rate
from FINANCIAL_LOAN
where EXTRACT(month from ISSUE_DATE)=11 and EXTRACT(year from ISSUE_DATE)=2021;

--AVG DTI
SELECT round(avg(dti)*100,2) as Avg_DTI
from FINANCIAL_LOAN;

--MTD Average Interest Rate
select round(avg(DTI) *100 ,2) as MTD_Avg_DTI
from FINANCIAL_LOAN
where EXTRACT(month from ISSUE_DATE)=12 and EXTRACT(year from ISSUE_DATE)=2021;

--PMTD Average Interest Rate
select round(avg(DTI) *100 ,2) as PMTD_Avg_DTI
from FINANCIAL_LOAN
where EXTRACT(month from ISSUE_DATE)=11 and EXTRACT(year from ISSUE_DATE)=2021;

--Good_Loan_Percentage
SELECT round((count(
    case
        when loan_status ='Fully Paid' or loan_status='Current' then id
        end)*100)/
    count(id),2) as Good_Loan_Percentage
    from FINANCIAL_LOAN;

--Good Loan Applications
select count(id) as Good_Loan_Applications
from FINANCIAL_LOAN
where LOAN_STATUS='Fully Paid' or LOAN_STATUS='Current';

--Good Loan Funded Amount
select sum(loan_amount) as Good_Loan_Funded_Amount
from FINANCIAL_LOAN
where LOAN_STATUS in ('Fully Paid','Current');

--Good Loan Total Amount Recieved
select sum(TOTAL_PAYMENT) as Good_Loan_Total_Amount_Recieved
from FINANCIAL_LOAN
where LOAN_STATUS in('Fully Paid','Current');

--Bad Loan Percentage
select round(count(
    CASE
        when LOAN_STATUS in('Charged Off') then id
        end)*100 / 
        count(id),2) as Bad_Loan_Percentage
from FINANCIAL_LOAN;

--Bad Loan Applications
select count(id) as Bad_Loan_Applications
from FINANCIAL_LOAN
where LOAN_STATUS = 'Charged Off';

--Bad Loan Funded Amount
select sum(loan_amount) as Bad_Loan_Funded_Amount
from FINANCIAL_LOAN
where LOAN_STATUS = 'Charged Off';

--Bad Loan Total Amount Recieved
select sum(TOTAL_PAYMENT) as Bad_Loan_Total_Amount_Recieved
from FINANCIAL_LOAN
where LOAN_STATUS = 'Charged Off';

-- Loan Status Grid View
SELECT loan_status,
   COUNT(id) AS Loan_Count,
    SUM(total_payment) AS Total_Amount_Received,
    SUM(loan_amount) AS Total_Funded_Amount,
    ROUND(AVG(int_rate * 100), 2) AS Interest_Rate,
    ROUND(AVG(dti * 100), 2) AS DTI
FROM
    FINANCIAL_LOAN
    GROUP BY
    loan_status;

-- DASHBOARD 2

--Total Loan Applications,Total Funded Amount,Total Amount Recieved per Month
select to_char(issue_date,'Month') as Month,count(id) as Total_Loan_Applications,
sum(LOAN_AMOUNT)as Total_Funded_Amount,
sum(TOTAL_PAYMENT) as Total_Amount_Recieved
from FINANCIAL_LOAN
group by to_char(issue_date,'Month')
order by min(extract(month from issue_date));

--Total Loan Applications,Total Funded Amount,Total Amount Recieved per State
select ADDRESS_STATE as State,count(id) as Total_Loan_Applications,
sum(LOAN_AMOUNT)as Total_Funded_Amount,
sum(TOTAL_PAYMENT) as Total_Amount_Recieved
from FINANCIAL_LOAN
group by ADDRESS_STATE
order by ADDRESS_STATE;

--Total Loan Applications,Total Funded Amount,Total Amount Recieved per Term
select TERM as Loan_Term,count(id) as Total_Loan_Applications,
sum(LOAN_AMOUNT)as Total_Funded_Amount,
sum(TOTAL_PAYMENT) as Total_Amount_Recieved
from FINANCIAL_LOAN
group by Term
order by Term;

--Total Loan Applications,Total Funded Amount,Total Amount Recieved per Employee Length
select EMP_LENGTH as Employee_Length,count(id) as Total_Loan_Applications,
sum(LOAN_AMOUNT)as Total_Funded_Amount,
sum(TOTAL_PAYMENT) as Total_Amount_Recieved
from FINANCIAL_LOAN
group by EMP_LENGTH
order by count(id) desc;

--Total Loan Applications,Total Funded Amount,Total Amount Recieved per Purpose
select PURPOSE as Loan_Purpose,count(id) as Total_Loan_Applications,
sum(LOAN_AMOUNT)as Total_Funded_Amount,
sum(TOTAL_PAYMENT) as Total_Amount_Recieved
from FINANCIAL_LOAN
group by PURPOSE
order by count(id) desc;

--Total Loan Applications,Total Funded Amount,Total Amount Recieved per Home Ownership
select Home_Ownership as Home_Ownership,count(id) as Total_Loan_Applications,
sum(LOAN_AMOUNT)as Total_Funded_Amount,
sum(TOTAL_PAYMENT) as Total_Amount_Recieved
from FINANCIAL_LOAN
group by Home_Ownership
order by count(id) desc;

--DASHBOARD 3
select *
from FINANCIAL_LOAN;