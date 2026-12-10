# Employee Specialization Hierarchy (EER Model)

![Employee EER Diagram](./employee-eer-diagram.png)

## Overview
This Extended Entity-Relationship (EER) diagram models an organizational employee database using **supertype/subtype specialization** to handle distinct compensation structures without storing null attributes.

## Key Design Decisions
* **Department Relationship:** A one-to-many (`1:M`) relationship connects `Department` to `EMPLOYEE` via the foreign key `Dept_Name`.
* **Disjoint Specialization (`D`):** Every `EMPLOYEE` belongs to at most one primary subtype (`HOURLY_EMPLOYEE`, `CONTRACT_EMPLOYEE`, or `SALARIED_EMPLOYEE`), controlled by the discriminator attribute `Emp_Type`.
* **Nested Specialization:** `SALARIED_EMPLOYEE` is further specialized into `SALESPERSON` (governed by `Is_Salesperson`) to track commission percentages exclusively for eligible staff.
* **Shared Primary/Foreign Keys:** All subtypes inherit `Emp_Num` as both their Primary Key (`PK`) and Foreign Key (`FK`) to enforce strict `1:1` inheritance.

