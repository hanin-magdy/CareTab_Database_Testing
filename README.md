# CareTab Healthcare System - Database Testing Project

## Project Overview
A relational database schema designed for a healthcare platform to execute backend data validation, verify data integrity, and perform SQL testing.

## Database Schema
- 5 Relational Tables: Departments, Doctors, Patients, Appointments, and Invoices.

## Key SQL Testing Scenarios
- Data Filtering: Extracting active patient records (WHERE).
- Table Joining: Linking patients, doctors, and appointments using LEFT JOIN.
- Data Integrity Checks: Identifying pending payments in invoices.
- Aggregate Functions & Grouping: Calculating net revenue by payment method using SUM and GROUP BY.
- Negative Tests: Checking that the database rejects bad data (foreign key violation, NULL in a NOT NULL column, duplicate primary key, deleting a parent row that is still used) and that the default value works.

## Files Included
- CareTab_Schema_And_Data.sql: Contains the database structure creation and seed data insertion.
- CareTab_Queries_And_Testing.sql: Contains the validation queries, the negative tests and the default value test. The expected result is written in a comment above each one.
