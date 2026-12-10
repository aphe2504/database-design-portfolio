-- ============================================================================
-- Project: Charter Trip Functional Dependency & Normalization (3NF)
-- Description: Eliminates transitive dependencies on Customer and Aircraft
--              attributes from the unnormalized CHART_TRIP table.
-- ============================================================================
show databases;
create database charter_3nf_schema;
use charter_3nf_schema;

CREATE TABLE CUSTOMER (
    CUST_NUM INT PRIMARY KEY,
    CUST_LastName VARCHAR(50) NOT NULL
);

CREATE TABLE AIRCRAFT (
    AC_NUMBER VARCHAR(20) PRIMARY KEY,
    MODEL_CODE VARCHAR(20) NOT NULL,
    MODEL_SEATS INT NOT NULL,
    MODEL_CHG_MILE DECIMAL(8, 2) NOT NULL
);

CREATE TABLE CHARTER (
    CHART_TRIP INT PRIMARY KEY,
    CHART_DATE DATE NOT NULL,
    CHART_CITY VARCHAR(50) NOT NULL,
    CHART_MILEAGE DECIMAL(8, 2) NOT NULL,
    CHART_PASSENGER INT DEFAULT 0,
    CHART_CARGO DECIMAL(10, 2) DEFAULT 0.00,
    PILOT VARCHAR(50) NOT NULL,
    COPILOT VARCHAR(50),
    FLT_ENGINEER VARCHAR(50),
    LOAD_MASTER VARCHAR(50),
    CUST_NUM INT NOT NULL,
    AC_NUMBER VARCHAR(20) NOT NULL,
    CONSTRAINT fk_charter_customer FOREIGN KEY (CUST_NUM) 
        REFERENCES CUSTOMER(CUST_NUM),
    CONSTRAINT fk_charter_aircraft FOREIGN KEY (AC_NUMBER) 
        REFERENCES AIRCRAFT(AC_NUMBER)
);
select * from CUSTOMER;
select * from AIRCRAFT;
select * from CHARTER;
