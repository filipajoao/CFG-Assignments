DROP DATABASE IF EXISTS Hospital;
CREATE DATABASE Hospital;
USE Hospital;


-- Patients table
CREATE TABLE Patients (
    PatientID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(100) NOT NULL,
    LastName VARCHAR(100) NOT NULL,
    DOB DATE NOT NULL,
    Email VARCHAR(250) UNIQUE,
    Telephone VARCHAR(100) NOT NULL
);


-- Doctors table
CREATE TABLE Doctors (
    DoctorID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(100) NOT NULL,
    LastName VARCHAR(100) NOT NULL
);


-- Appointments table
CREATE TABLE Appointments (
    AppID INT PRIMARY KEY AUTO_INCREMENT,
    AppType VARCHAR(250) NOT NULL,
    AppDate DATE NOT NULL,
    AppTime TIME NOT NULL,
    PatientID INT NOT NULL,
    DoctorID INT NOT NULL,
    FOREIGN KEY (PatientID) REFERENCES Patients(PatientID),
    FOREIGN KEY (DoctorID) REFERENCES Doctors(DoctorID)
);


-- Inserting values into the table "patients"

INSERT INTO Patients (FirstName, LastName, DOB, Email, Telephone) VALUES
('Maria', 'Almeida', '1979-06-23', 'marialmeida@hotmail.com', '7553457798'),
('Leonor', 'Santos', '1999-10-03', 'leonorsantos@hotmail.com', '7853486537'),
('Carolina', 'Rodrigues', '2002-01-01', 'carolrod@gmail.com', '7929470037'),
('Andre', 'Pires', '2000-12-25', 'piresandre@outlokk.com', '7234869054'),
('Jose', 'Fernandes', '1988-04-01', 'jose01fern@hotmail.com', '7578345620'),
('Tatiana', 'Semedo', '2005-09-20', 'tatisemedo@gmail.com', '71894056284'),
('Yasmine', 'Pereira', '2010-03-10', 'yasmpereira@hotmail.com', '7493057194'),
('Joao', 'Graca', '1979-06-23', 'j.graca@hotmail.com', '7492035378'),
('Maria', 'Gomes', '1997-06-23', 'mariagomes@hotmail.com', '7328950436'),
 ('Lucinda', 'Penas', '2004-10-28', 'lucindapenas@hotmail.com', '7495738295') ;


-- Inserting values into the doctors table
INSERT INTO Doctors (FirstName, LastName) VALUES
('Sohpie', 'Adams'),
('John', 'Woods'),
('Anna', 'Blair'),
('Alen', 'Lee'),
('Paul', 'Miller'),
('Vanessa', 'Semedo'),
('Marie', 'Gray'),
('Flora', 'Williams'),
('Cynthia', 'Baker'),
('Nichole', 'La Roche');



-- Inserting values into the appointments table
INSERT INTO Appointments (AppType, PatientID, DoctorID, AppDate, AppTime)
VALUES
('Consultation', 3, 5, '2026-06-22', '12:23:00'),
('Check-Up', 1, 2, '2026-06-22', '08:00:00'),
('Routine', 2, 4, '2026-06-23', '10:30:00'),
('Vaccination', 4, 1, '2026-06-23', '11:45:00'),
('Bloop Pressure', 5, 6, '2026-06-23', '09:00:00'),
('Check-up', 6, 7, '2026-06-23', '10:15:00'),
('Consultation', 7, 8, '2026-06-23', '15:30:00'),
('Pap Smear', 8, 9, '2026-06-23', '09:20:00'),
('Consultation', 9, 10, '2026-06-23', '10:45:00'),
('Consultation', 10, 3, '2026-06-23', '08:30:00'),
('Emergency', 3, 6, '2026-06-24', '08:00:00'),
('Blood Test', 7, 4, '2026-06-24', '09:20:00'),
('Check-up', 9, 2, '2026-06-24', '10:00:00'),
('Vaccination', 2, 3, '2026-06-24', '12:00:00'),
('Consultation', 7, 9, '2026-06-22', '12:23:00');



-- All apointments on the day: 2026-06-22
 -- SELECT * 
-- FROM Appointments
-- WHERE AppDate= '2026-06-22';





-- Showing appointments on the 23rd of June from the earliest 
-- SELECT AppDate, AppTime AS TodaysAppointments
-- FROM Appointments
-- WHERE AppDate= '2026-06-23'
-- ORDER BY AppTime;




-- Showing the name of doctors with appointments on the 23rd of June
-- SELECT FirstName, LastName 
-- FROM Doctors, Appointments 
-- WHERE Doctors.DoctorID = Appointments.DoctorID AND AppDate= '2026-06-23'
-- ORDER BY FirstName ASC ;




-- Shows the earlist appointment on the 24th of June
-- SELECT MIN(AppTime) AS EarliestAppointment
-- FROM Appointments
-- WHERE AppDate = '2026-06-24';



-- Shows every patients and their appointments + time and type
-- SELECT Concat(TRIM(Patients.FirstName), ' ', TRIM(Patients.LastName)) AS FullName,  AppDate,AppTime, AppType 
--  FROM Appointments INNER JOIN Patients
 -- ON Appointments.PatientID = Patients.PatientID;



-- Shows all the appointments with the doctors and their patients 
-- SELECT Concat(TRIM(Patients.FirstName), ' ', TRIM(Patients.LastName)) AS PatientsFullName,
-- Concat(TRIM(Doctors.FirstName), ' ', TRIM(Doctors.LastName)) AS DoctorsFullName, AppDate
-- FROM Appointments INNER JOIN Patients
-- ON Appointments.PatientID = Patients.PatientID
-- INNER JOIN Doctors ON Appointments.DoctorID = Doctors.DoctorID;



-- The number of appointments in the system
-- SELECT COUNT(AppID) AS NumberOfAppointments 
-- FROM Appointments;



-- Deleting an appointment
-- DELETE FROM Appointments 
-- WHERE AppDate = '2026-06-24' AND AppTime = '12:00:00';



-- By selection the doctors ID, we can get their appointments and all the information about it. 
 CREATE PROCEDURE FindDoctor(IN ID INT)
BEGIN
    SELECT Doctors.FirstName, AppType, AppDate, AppTime
    FROM Doctors, Appointments
    WHERE Doctors.DoctorID = Appointments.DoctorID
      AND Doctors.DoctorID = ID;
END


  CALL FindDoctor (3);


 