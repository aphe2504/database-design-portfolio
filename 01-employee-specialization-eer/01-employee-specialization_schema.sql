-- Project: Employee Specialization Hierarchy (EER Model)
-- Description: Implements supertype/subtype disjoint specialization with
--              shared primary/foreign keys to enforce 1:1 inheritance.
-- ============================================================================

CREATE TABLE Department (
    Dept_name VARCHAR(50) PRIMARY KEY,
    Internal_Mailbox VARCHAR(20),
    Office_Extension VARCHAR(10));

CREATE TABLE EMPLOYEE (
    Emp_Num INT PRIMARY KEY,
    Dept_Name VARCHAR(50) NOT NULL,
    Emp_name VARCHAR(100) NOT NULL,
    Emp_Address VARCHAR(255),
    Emp_Type CHAR(1) NOT NULL CHECK (Emp_Type IN ('H', 'C', 'S')),
    CONSTRAINT fk_emp_dept FOREIGN KEY (Dept_Name) 
        REFERENCES Department(Dept_name));

CREATE TABLE HOURLY_EMPLOYEE (
    Emp_Num INT PRIMARY KEY,
    Hourly_Wage DECIMAL(10, 2) NOT NULL,
    Target_Weekly_Hours DECIMAL(5, 2),
    CONSTRAINT fk_hourly_emp FOREIGN KEY (Emp_Num) 
        REFERENCES EMPLOYEE(Emp_Num) ON DELETE CASCADE
);

CREATE TABLE CONTRACT_EMPLOYEE (
    Emp_Num INT PRIMARY KEY,
    Contract_Start_Date DATE NOT NULL,
    Contract_End_Date DATE,
    Billing_Rate DECIMAL(10, 2) NOT NULL,
    CONSTRAINT fk_contract_emp FOREIGN KEY (Emp_Num) 
        REFERENCES EMPLOYEE(Emp_Num) ON DELETE CASCADE
);

CREATE TABLE SALARIED_EMPLOYEE (
    Emp_Num INT PRIMARY KEY,
    Yearly_Salary DECIMAL(12, 2) NOT NULL,
    Is_Salesperson BOOLEAN NOT NULL DEFAULT FALSE,
    CONSTRAINT fk_salaried_emp FOREIGN KEY (Emp_Num) 
        REFERENCES EMPLOYEE(Emp_Num) ON DELETE CASCADE);

CREATE TABLE SALESPERSON (
    Emp_Num INT PRIMARY KEY,
    Commission_Sales_Percent DECIMAL(5, 2) NOT NULL,
    CONSTRAINT fk_salesperson_salaried FOREIGN KEY (Emp_Num) 
        REFERENCES SALARIED_EMPLOYEE(Emp_Num) ON DELETE CASCADE);
