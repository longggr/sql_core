USE fresher_management;
#cau 2
SELECT
    MONTH(Birth_Date) AS Birth_Month,
    GROUP_CONCAT(Full_Name SEPARATOR ', ') AS Trainees,
    COUNT(*) AS Total_Trainees
FROM Trainee
WHERE ET_IQ + ET_Gmath >= 20
  AND ET_IQ >= 8
  AND ET_Gmath >= 8
  AND ET_English >= 18
GROUP BY MONTH(Birth_Date)
ORDER BY Birth_Month;
#cau 3
SELECT
    TraineeID,
    Full_Name,
    Birth_Date,
    TIMESTAMPDIFF(YEAR, Birth_Date, CURDATE()) AS Age,
    Gender,
    Tranning_Class,
    VTI_Account
FROM Trainee
WHERE CHAR_LENGTH(Full_Name) = (
    SELECT MAX(CHAR_LENGTH(Full_Name))
    FROM Trainee
);
#cau 4
SELECT *
FROM Trainee
WHERE ET_IQ + ET_Gmath >= 20
  AND ET_IQ >= 8
  AND ET_Gmath >= 8
  AND ET_English >= 18;