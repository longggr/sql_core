USE testdb;

#cau 1
SELECT * FROM `Account`
         LEFT JOIN Department ON Account.DepartmentID = Department.DepartmentID
ORDER BY AccountID;

#CAU 2
SELECT *
FROM `Account`
WHERE CreateDate > '2010-12-20';

#cau 3
SELECT AccountID, Email, Username, FullName, PositionName FROM Account
JOIN Position ON Account.PositionID = Position.PositionID
WHERE PositionName = 'Dev';

#CAU 4
SELECT Department.DepartmentID, Department.DepartmentName, COUNT(Account.AccountID) FROM Department
JOIN Account ON Department.DepartmentID = Account.DepartmentID
GROUP BY Department.DepartmentID, Department.DepartmentName
HAVING COUNT(Account.AccountID) > 3;


#CAU 5
SELECT Question.QuestionID, Question.Content, COUNT(ExamQuestion.ExamID)
FROM Question
JOIN ExamQuestion ON Question.QuestionID = ExamQuestion.QuestionID
GROUP BY Question.QuestionID, Question.Content
HAVING COUNT(ExamQuestion.ExamID) >= ALL (
    SELECT COUNT(ExamID)
    FROM ExamQuestion
    GROUP BY QuestionID
);

#CAU 6
SELECT CategoryQuestion.CategoryID, CategoryQuestion.CategoryName, COUNT(Question.QuestionID)
FROM CategoryQuestion
         LEFT JOIN Question ON CategoryQuestion.CategoryID = Question.CategoryID
GROUP BY CategoryQuestion.CategoryID, CategoryQuestion.CategoryName
ORDER BY CategoryQuestion.CategoryID;

#CAU 17
#A)
SELECT Account.AccountID, Account.Email, Account.Username, Account.FullName
FROM Account
         JOIN GroupAccount ON Account.AccountID = GroupAccount.AccountID
WHERE GroupAccount.GroupID = 1;

#B)
SELECT Account.AccountID, Account.Email, Account.Username, Account.FullName
FROM Account
    JOIN GroupAccount ON Account.AccountID = GroupAccount.AccountID
WHERE GroupAccount.GroupID = 1;

#C)
SELECT Account.AccountID, Account.Email, Account.Username, Account.FullName
FROM Account
    JOIN GroupAccount ON Account.AccountID = GroupAccount.AccountID
WHERE GroupAccount.GroupID = 1
UNION
SELECT Account.AccountID, Account.Email, Account.Username, Account.FullName
FROM Account
    JOIN GroupAccount ON Account.AccountID = GroupAccount.AccountID
WHERE GroupAccount.GroupID = 2;

