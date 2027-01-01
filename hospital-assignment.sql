-- =====================================================
-- Hospital Data Assignment
-- 30-Days SQL Micro Course by Satish Dhawale (Skill Course)
-- =====================================================

CREATE DATABASE HOSPITAL;

USE HOSPITAL;

CREATE TABLE hospital_data (
    Hospital_Name VARCHAR(100),
    Location VARCHAR(100),
    Department VARCHAR(100),
    Doctors_Count INT,
    Patients_Count INT,
    Admission_Date DATE,
    Discharge_Date DATE,
    Medical_Expenses DECIMAL(10,2)
);

-- Dates in the CSV are in DD-MM-YYYY format
SET DATEFORMAT DMY;

-- Importing CSV file (update the file path as needed)
-- BULK INSERT hospital_data
-- FROM 'D:\Hospital_Data.csv'
-- WITH (
--     FIRSTROW = 2,
--     FIELDTERMINATOR = ',',
--     ROWTERMINATOR = '\n'
-- );

-- 1. Total Number of Patients
SELECT SUM(Patients_Count) AS Total_Patients
FROM hospital_data;

-- 2. Average Number of Doctors per Hospital
SELECT Hospital_Name,
       AVG(CAST(Doctors_Count AS FLOAT)) AS Avg_Doctors
FROM hospital_data
GROUP BY Hospital_Name;

-- 3. Top 3 Departments with the Highest Number of Patients
SELECT TOP 3 Department,
       SUM(Patients_Count) AS Total_Patients
FROM hospital_data
GROUP BY Department
ORDER BY Total_Patients DESC;

-- 4. Hospital with the Maximum Medical Expenses
SELECT TOP 1 Hospital_Name,
       SUM(Medical_Expenses) AS Total_Expenses
FROM hospital_data
GROUP BY Hospital_Name
ORDER BY Total_Expenses DESC;

-- 5. Daily Average Medical Expenses
SELECT Hospital_Name,
       ROUND(SUM(Medical_Expenses) * 1.0 /
             SUM(DATEDIFF(DAY, Admission_Date, Discharge_Date)), 2)
             AS Daily_Avg_Expenses
FROM hospital_data
GROUP BY Hospital_Name;

-- 6. Longest Hospital Stay
SELECT TOP 1 Hospital_Name, Department,
       DATEDIFF(DAY, Admission_Date, Discharge_Date) AS Length_of_Stay
FROM hospital_data
ORDER BY Length_of_Stay DESC;

-- 7. Total Patients Treated Per City
SELECT Location AS City,
       SUM(Patients_Count) AS Total_Patients
FROM hospital_data
GROUP BY Location;

-- 8. Average Length of Stay Per Department
SELECT Department,
       ROUND(AVG(DATEDIFF(DAY, Admission_Date, Discharge_Date) * 1.0), 2)
             AS Avg_Length_of_Stay
FROM hospital_data
GROUP BY Department;

-- 9. Department with the Lowest Number of Patients
SELECT TOP 1 Department,
       SUM(Patients_Count) AS Total_Patients
FROM hospital_data
GROUP BY Department
ORDER BY Total_Patients ASC;

-- 10. Monthly Medical Expenses Report
SELECT FORMAT(Admission_Date, 'yyyy-MM') AS Month,
       SUM(Medical_Expenses) AS Monthly_Expenses
FROM hospital_data
GROUP BY FORMAT(Admission_Date, 'yyyy-MM')
ORDER BY Month;
