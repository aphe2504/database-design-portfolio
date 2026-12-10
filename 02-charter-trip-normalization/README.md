# Charter Trip Functional Dependency & Normalization

![Charter Dependency Diagram](./charter-dependency-diagram.png)

## Overview
This dependency diagram analyzes an unnormalized charter flight table (`CHART_TRIP`) to identify functional and transitive dependencies before decomposing the schema into **Third Normal Form (3NF)**.

## Dependency Analysis
* **Primary Key (`CHART_TRIP`):** Uniquely determines trip-specific attributes (`CHART_DATE`, `CHART_CITY`, `CHART_MILEAGE`, `CHART_PASSENGER`, `CHART_CARGO`), crew assignments (`PILOT`, `COPILOT`, `FLT_ENGINEER`, `LOAD_MASTER`), and foreign keys (`CUST_NUM`, `AC_NUMBER`).
* **Customer Transitive Dependency:** `CUST_NUM` $\rightarrow$ `CUST_LastName` (Customer details depend on the customer ID rather than the charter trip).
* **Aircraft Transitive Dependencies:** `AC_NUMBER` $\rightarrow$ `MODEL_CODE`, `MODEL_SEATS`, `MODEL_CHG_MILE` (Aircraft specifications depend on the aircraft tail number rather than the trip).

## Resulting 3NF Decomposition
To eliminate update, insertion, and deletion anomalies, the table decomposes into separate relations:
1. **`CHARTER`** (`CHART_TRIP` [PK], `CHART_DATE`, `CHART_CITY`, `CHART_MILEAGE`, `CHART_PASSENGER`, `CHART_CARGO`, `PILOT`, `COPILOT`, `FLT_ENGINEER`, `LOAD_MASTER`, `CUST_NUM` [FK], `AC_NUMBER` [FK])
2. **`CUSTOMER`** (`CUST_NUM` [PK], `CUST_LastName`)
3. **`AIRCRAFT`** (`AC_NUMBER` [PK], `MODEL_CODE`, `MODEL_SEATS`, `MODEL_CHG_MILE`)

