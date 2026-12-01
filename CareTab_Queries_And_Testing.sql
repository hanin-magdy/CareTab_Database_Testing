USE CareTab_DB;

-- =====================================================
-- Part 1: Validation queries
-- =====================================================

-- 1. Data filtering: patients with active insurance
-- Expected: 2 rows (Mohamed Reda, Mona El-Sayed)
SELECT * FROM Patients WHERE Insurance_Status = 'Active';

-- 2. LEFT JOIN: every appointment with its patient and doctor
-- Expected: 3 rows (one per appointment)
SELECT P.Full_Name AS Patient_Name, D.Doctor_Name, A.Appointment_Date, A.Status
FROM Appointments A
LEFT JOIN Patients P ON A.Patient_ID = P.Patient_ID
LEFT JOIN Doctors D ON A.Doctor_ID = D.Doctor_ID;

-- 3. Data integrity: invoices that are still pending
-- Expected: 1 row (Invoice 2, 350.00, Credit Card)
SELECT * FROM Invoices WHERE Payment_Status = 'Pending';

-- 4. Aggregate functions and GROUP BY: net revenue of paid invoices per payment method
-- Expected: 1 row (Insurance = 450.00, which is 500.00 - 50.00)
SELECT Payment_Method, SUM(Total_Amount - Discount_Amount) AS Net_Revenue
FROM Invoices
WHERE Payment_Status = 'Paid'
GROUP BY Payment_Method;

-- =====================================================
-- Part 2: Negative tests (each statement should be rejected)
-- Expected results below are for MySQL 8 with default strict mode.
-- =====================================================

-- 5. Appointment for a patient that does not exist (foreign key)
-- Expected: ERROR 1452, a foreign key constraint fails
INSERT INTO Appointments (Patient_ID, Doctor_ID, Appointment_Date, Status)
VALUES (99, 1, '2026-11-01', 'Scheduled');

-- 6. Doctor without a name (NOT NULL)
-- Expected: ERROR 1048, Column 'Doctor_Name' cannot be null
INSERT INTO Doctors (Doctor_Name, Specialty, Department_ID, Consultation_Fee)
VALUES (NULL, 'Cardiology', 1, 500.00);

-- 7. Department with an ID that already exists (primary key)
-- Expected: ERROR 1062, Duplicate entry '1' for key 'Departments.PRIMARY'
INSERT INTO Departments (Department_ID, Department_Name, Location)
VALUES (1, 'Neurology', 'Building C - Floor 1');

-- 8. Delete a department that still has doctors (foreign key)
-- Expected: ERROR 1451, cannot delete or update a parent row
DELETE FROM Departments WHERE Department_ID = 1;

-- =====================================================
-- Part 3: Default value test (rolled back, so the data stays the same)
-- =====================================================

-- 9. A new patient without Insurance_Status should get the default 'Inactive'
-- Expected: 1 row with Insurance_Status = 'Inactive'
START TRANSACTION;
INSERT INTO Patients (Full_Name, Gender, Age, Phone, Created_At)
VALUES ('Test Patient', 'Female', 30, '01000000000', '2026-10-20');
SELECT Full_Name, Insurance_Status FROM Patients WHERE Full_Name = 'Test Patient';
ROLLBACK;
