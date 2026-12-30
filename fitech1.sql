create database if not exists fintech_risk_analytics;
use fintech_risk_analytics;

set global local_infile=1;
create table if not exists credit_risk(
  person_age int,
  person_income int,
  person_home_ownership varchar(20),
  person_emp_length decimal(5,2),
  loan_intent varchar(30),
  loan_grade varchar(5),
  loan_amnt decimal(10,2),
  loan_int_rate DECIMAL(5,2),
  loan_status TINYINT,
  loan_percent_income DECIMAL(5,2),
  cb_person_default_on_file VARCHAR(5),
  cb_person_cred_hist_length INT,
  income_band VARCHAR(30),
  default_label VARCHAR(15)
);
LOAD DATA LOCAL INFILE 'G:/Top_Mentor Notes/Project/FinTech Loan Default Risk & Credit Portfolio Analytics/clean_credit_risk.csv'
INTO TABLE credit_risk
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- Verify loaded row count
SELECT COUNT(*) AS total_loans FROM credit_risk;