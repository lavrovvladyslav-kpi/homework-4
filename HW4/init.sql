CREATE DATABASE IF NOT EXISTS my_database;

USE my_database;

CREATE TABLE IF NOT EXISTS titanic (
    PassengerId INT PRIMARY KEY,
    Survived INT,
    Pclass INT,
    Name VARCHAR(255),
    Sex VARCHAR(50),
    Age FLOAT,
    SibSp INT,
    Parch INT,
    Ticket VARCHAR(50),
    Fare FLOAT,
    Cabin VARCHAR(20),
    Embarked VARCHAR(10)
);

LOAD DATA INFILE '/var/lib/mysql-files/titanic.csv'
    INTO TABLE titanic
    FIELDS TERMINATED BY ","
    ENCLOSED BY '"'
    LINES TERMINATED BY "\r\n"
    IGNORE 1 ROWS
    (@PassengerId, @Survived, @Pclass, @Name, @Sex, @Age, @SibSp, @Parch, @Ticket, @Fare, @Cabin, @Embarked)
    SET
        PassengerId = @PassengerId,
        Survived = @Survived,
        Pclass = @Pclass,
        Name = @Name,
        Sex = @Sex,
        Age = NULLIF(@Age, ''),
        SibSp = @SibSp,
        Parch = @Parch,
        Ticket = @Ticket,
        Fare = @Fare,
        Cabin = NULLIF(@Cabin, ''),
        Embarked = NULLIF(@Embarked, '');