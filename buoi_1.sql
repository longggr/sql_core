DROP DATABASE IF EXISTS testdb;
create database if not exists  testdb;
use testdb;
-- CODE 2 BUỔI ĐẦU
CREATE TABLE Department (
    DepartmentID INT PRIMARY KEY AUTO_INCREMENT,
    DepartmentName VARCHAR(100) NOT NULL
);
CREATE TABLE `Position`(
    PositionID INT PRIMARY KEY AUTO_INCREMENT,
    PositionName ENUM('Dev', 'Test', 'Scrum Master', 'PM') NOT NULL
);
CREATE TABLE `Account`(
    AccountID INT PRIMARY KEY AUTO_INCREMENT,
    Email VARCHAR(30) NOT NULL UNIQUE ,
    Username VARCHAR(30) NOT NULL,
    FullName VARCHAR(30) NOT NULL,
    DepartmentID INT,
    PositionID INT,
    CreateDate DATE,
    FOREIGN KEY (DepartmentID) REFERENCES Department(DepartmentID),
    FOREIGN KEY (PositionID) REFERENCES `Position`(PositionID)
);

CREATE TABLE `Group`(
    GroupID TINYINT PRIMARY KEY AUTO_INCREMENT,
    GroupName VARCHAR(50) NOT NULL ,
    CreatorID INT NOT NULL ,
    CreateDate DATE NOT NULL ,
    FOREIGN KEY (CreatorId) REFERENCES Account(AccountID)
);
# Bảng trung gian đánh primary key ở 2 cột:))
CREATE TABLE GroupAccount(
    GroupID TINYINT ,
    AccountID INT,
    JoinDate DATETIME,
    PRIMARY KEY (GroupID,AccountID),
    FOREIGN KEY (GroupID) REFERENCES `Group`(GroupID),
    FOREIGN KEY (AccountID) REFERENCES Account(AccountID)
);

CREATE TABLE TypeQuestion (
    TypeID INT AUTO_INCREMENT PRIMARY KEY ,
    TypeName ENUM('Essay','Multiple-Choice') NOT NULL UNIQUE
);
CREATE TABLE CategoryQuestion(
    CategoryID INT AUTO_INCREMENT PRIMARY KEY ,
    CategoryName VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Question(
    QuestionID INT AUTO_INCREMENT PRIMARY KEY ,
    Content TEXT NOT NULL ,
    CategoryID INT NOT NULL ,
    TypeID INT NOT NULL ,
    CreatorID INT NOT NULL ,
    CreateDate DATETIME ,
    FOREIGN KEY (CategoryID) REFERENCES CategoryQuestion(CategoryID),
    FOREIGN KEY (TypeID) REFERENCES TypeQuestion(TypeID),
    FOREIGN KEY (CreatorID) REFERENCES Account(AccountID)
);

CREATE TABLE Answer(
    AnswerID INT AUTO_INCREMENT PRIMARY KEY ,
    QuestionID INT NOT NULL ,
    Content TEXT NOT NULL ,
    IsCorrect BOOLEAN NOT NULL ,
    FOREIGN KEY (QuestionID) REFERENCES Question(QuestionID)
);
CREATE TABLE Exam(
    ExamID INT AUTO_INCREMENT PRIMARY KEY,
    Code VARCHAR(50) NOT NULL UNIQUE ,
    Title VARCHAR(100) NOT NULL ,
    CategoryID INT NOT NULL ,
    Duration INT NOT NULL,
    CreatorID INT NOT NULL,
    CreateDate DATETIME,
    FOREIGN KEY (CategoryID) REFERENCES CategoryQuestion(CategoryID),
    FOREIGN KEY (CreatorID) REFERENCES Account(AccountID)
);
CREATE TABLE ExamQuestion(
    ExamID INT NOT NULL ,
    QuestionID INT,
    PRIMARY KEY (ExamID,QuestionID),
    FOREIGN KEY (ExamID) REFERENCES Exam(ExamID),
    FOREIGN KEY (QuestionID) REFERENCES Question(QuestionID)
);
SELECT PositionID, PositionName FROM `Position` ORDER BY PositionID;

