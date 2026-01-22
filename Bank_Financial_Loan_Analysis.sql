use Bank_Financial_Loan;

select * from financial_loan;
select count(id) from financial_loan;
# 1) Total Loan Application
# Month to Date(MTD) for total loan application for the current calender
select date_format(str_to_date(issue_date,'%d-%m-%Y'),'%M') as 'Month',
	   count(*) as 'No of Loans' 
from financial_loan
group by date_format(str_to_date(issue_date,'%d-%m-%Y'),'%M');

# Month over Month(MOM) track for the total loan application
select 
		*,
        lag(`No of Loans`) over(order by `Month_number`) as 'Previous Month Total Loans',
        ((`No of Loans` - lag(`No of Loans`) over(order by `Month_number`)) * 100 / lag(`No of Loans`) over(order by `Month_number`)) as 'MOM'
from (	select month(str_to_date(issue_date,'%d-%m-%Y')) as 'Month_number',
			   date_format(str_to_date(issue_date,'%d-%m-%Y'),'%M') as 'Month',
		       count(*) as 'No of Loans' 
		from financial_loan
		group by date_format(str_to_date(issue_date,'%d-%m-%Y'),'%M'),month(str_to_date(issue_date,'%d-%m-%Y'))
) as t
order by `Month_Number`;


# 2) Total Funded Amount
# Month to Date(MTD) of the total funded amount
select date_format(str_to_date(issue_date,'%d-%m-%Y'),'%M') as 'Month',
	   sum(loan_amount) as 'Total Fund Disbursed'
from financial_loan
group by date_format(str_to_date(issue_date,'%d-%m-%Y'),'%M');

# Month Over Month Change(MOM) for the total funded amount
select *,
	   lag(`Total Fund Disbursed`) over(order by `Month Number`) as 'Previous Month Total Funded Amount',
       (`Total Fund Disbursed` - lag(`Total Fund Disbursed`) over(order by `Month Number`)) * 100 / lag(`Total Fund Disbursed`) over(order by `Month Number`)
from ( select month(str_to_date(issue_date,'%d-%m-%Y')) as 'Month Number',
	   date_format(str_to_date(issue_date,'%d-%m-%Y'),'%M') as 'Month',
	   sum(loan_amount) as 'Total Fund Disbursed'
	   from financial_loan
	   group by date_format(str_to_date(issue_date,'%d-%m-%Y'),'%M'),month(str_to_date(issue_date,'%d-%m-%Y')) 
	 ) as t;
     

# 3) Total amount recieved
# Month to Date(MTD) total amount recieved
select month(str_to_date(issue_date,'%d-%m-%Y')) as 'Month Number',
	   date_format(str_to_date(issue_date,'%d-%m-%Y'),'%M') as 'Month Name',
	   sum(total_payment) as 'Amount Recieved'
from financial_loan
group by date_format(str_to_date(issue_date,'%d-%m-%Y'),'%M'),month(str_to_date(issue_date,'%d-%m-%Y'));

# Month Over Month Evaluation
select *,
	   lag(`Amount Recieved`) over(order by `Month Number`) as 'Previous Month Recieved Amount',
       ((`Amount Recieved` - lag(`Amount Recieved`) over(order by `Month Number`)) * 100) / lag(`Amount Recieved`) over(order by `Month Number`)
from (
		select month(str_to_date(issue_date,'%d-%m-%Y')) as 'Month Number',
			   date_format(str_to_date(issue_date,'%d-%m-%Y'),'%M') as 'Month Name',
			   sum(total_payment) as 'Amount Recieved'
		from financial_loan
		group by date_format(str_to_date(issue_date,'%d-%m-%Y'),'%M'),month(str_to_date(issue_date,'%d-%m-%Y'))
) as t;


# 4) Average Interest Rate
# Month to Date (MTD) Average interest Rate

select date_format(str_to_date(issue_date,'%d-%m-%Y'),'%M') as 'Average Interest Rate',
	   avg(int_rate) * 100
from financial_loan
group by date_format(str_to_date(issue_date,'%d-%m-%Y'),'%M');

# Month over Month Average Interest Rate
select month(str_to_date(issue_date,'%d-%m-%Y')) as 'Month Number',
	   date_format(str_to_date(issue_date,'%d-%m-%Y'),'%M') as 'Month',
	   avg(int_rate) * 100 as 'Average Interest Rate',
       lag(avg(int_rate) * 100) over(order by month(str_to_date(issue_date,'%d-%m-%Y'))) as 'Previous Month Average Interest Rate',
       (avg(int_rate) * 100 - lag(avg(int_rate) * 100) over(order by month(str_to_date(issue_date,'%d-%m-%Y')))) * 100 / lag(avg(int_rate) * 100) over(order by month(str_to_date(issue_date,'%d-%m-%Y'))) as 'MOM Change'
from financial_loan
group by date_format(str_to_date(issue_date,'%d-%m-%Y'),'%M'),month(str_to_date(issue_date,'%d-%m-%Y'));


# 5) Average DTI (Dept to income ratio)
# MTD evaluation for Average DTI
select date_format(str_to_date(issue_date,'%d-%m-%Y'),'%M'),
	   avg(dti) from financial_loan
group by date_format(str_to_date(issue_date,'%d-%m-%Y'),'%M');

# MOM 
select month(str_to_date(issue_date,'%d-%m-%Y')) as 'Month Number',
       date_format(str_to_date(issue_date,'%d-%m-%Y'),'%M'),
	   avg(dti) as 'Average DTI',
       lag(avg(dti)) over(order by month(str_to_date(issue_date,'%d-%m-%Y'))) as 'Previous Month Average DTI',
       (avg(dti) - lag(avg(dti)) over(order by month(str_to_date(issue_date,'%d-%m-%Y')))) * 100/ lag(avg(dti)) over(order by month(str_to_date(issue_date,'%d-%m-%Y'))) as 'MOM'
       from financial_loan 
group by date_format(str_to_date(issue_date,'%d-%m-%Y'),'%M'),month(str_to_date(issue_date,'%d-%m-%Y'));

# good loan
select * from financial_loan;