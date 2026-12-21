CREATE DATABASE IF NOT EXISTS Fresher_Management;
USE Fresher_Management;

CREATE TABLE Trainee(
    TraineeID INT AUTO_INCREMENT PRIMARY KEY ,
    Full_Name VARCHAR(100) NOT NULL ,
    Gender ENUM('male', 'female', 'unknown'),
    ET_IQ INT NOT NULL ,
    ET_Gmath INT NOT NULL ,
    ET_English INT NOT NULL ,
    Tranning_Class VARCHAR(50) NOT NULL ,
    Evaluation_Notes TEXT,
    CHECK ( ET_IQ BETWEEN 0 AND 20),
    CHECK ( ET_English BETWEEN 0 AND 50),
    CHECK ( ET_Gmath BETWEEN 0 AND 20)
);

ALTER TABLE Trainee
    ADD COLUMN Birth_Date DATE NOT NULL ,
    ADD COLUMN VTI_Account VARCHAR(100) NOT NULL UNIQUE ;
#seed
INSERT INTO Trainee
(Full_Name, Birth_Date, Gender, ET_IQ, ET_Gmath,
 ET_English, Tranning_Class, Evaluation_Notes, VTI_Account)
VALUES
    ('Nguyen Van An', '2003-05-20', 'male', 18, 17, 45, 'Java01', 'Good', 'an.nguyen'),
    ('Tran Thi Binh', '2004-08-15', 'female', 16, 19, 40, 'Java01', 'Excellent', 'binh.tran'),
    ('Le Van Cuong', '2002-10-10', 'male', 15, 14, 35, 'Java02', 'Average', 'cuong.le'),
    ('Pham Thi Dung', '2003-03-25', 'female', 19, 18, 48, 'Java02', 'Very Good', 'dung.pham'),
    ('Hoang Van Em', '2004-12-01', 'male', 12, 13, 30, 'Java03', NULL, 'em.hoang'),
    ('Nguyen Thi Hoa', '2003-07-18', 'female', 17, 16, 42, 'Java03', 'Good', 'hoa.nguyen'),
    ('Do Van Hung', '2002-09-09', 'male', 14, 15, 38, 'Java01', 'Average', 'hung.do'),
    ('Bui Thi Lan', '2004-01-30', 'female', 20, 20, 50, 'Java02', 'Excellent', 'lan.bui'),
    ('Vu Van Minh', '2003-11-11', 'male', 13, 12, 32, 'Java03', 'Needs improvement', 'minh.vu'),
    ('Dang Thi Nga', '2002-06-22', 'female', 18, 17, 46, 'Java01', 'Very Good', 'nga.dang');

SELECT * FROM Trainee;

SELECT COUNT(*) AS Total_Trainees
FROM Trainee;