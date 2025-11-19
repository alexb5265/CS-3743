-- database creation

CREATE DATABASE FantasyFootballDB;
USE FantasyFootballDB;

-- table creation
CREATE TABLE User (
    UserID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    PasswordHash VARCHAR(255) NOT NULL
);
CREATE TABLE League (
    LeagueID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    CommissionerID INT,
    FOREIGN KEY (CommissionerID) REFERENCES User(UserID)
);
CREATE TABLE FantasyTeam (
    TeamID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    UserID INT,
    LeagueID INT,
    FOREIGN KEY (UserID) REFERENCES User(UserID),
    FOREIGN KEY (LeagueID) REFERENCES League(LeagueID)
);
CREATE TABLE Player (
    PlayerID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Position VARCHAR(20),
    RealTeam VARCHAR(50)
);
CREATE TABLE Game (
    GameID INT AUTO_INCREMENT PRIMARY KEY,
    Week INT NOT NULL,
    Date DATE,
    Season INT,
    HomeTeam VARCHAR(50),
    AwayTeam VARCHAR(50)
);
CREATE TABLE PlayerGameStat (
    StatID INT AUTO_INCREMENT PRIMARY KEY,
    PlayerID INT,
    GameID INT,
    PassingYards INT DEFAULT 0,
    RushingYards INT DEFAULT 0,
    Touchdowns INT DEFAULT 0,
    Interceptions INT DEFAULT 0,
    FantasyPoints DECIMAL(5,2) DEFAULT 0,
    FOREIGN KEY (PlayerID) REFERENCES Player(PlayerID),
    FOREIGN KEY (GameID) REFERENCES Game(GameID)
);
CREATE TABLE RosterSlot (
    SlotID INT AUTO_INCREMENT PRIMARY KEY,
    TeamID INT,
    PlayerID INT,
    Week INT,
    IsActive BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (TeamID) REFERENCES FantasyTeam(TeamID),
    FOREIGN KEY (PlayerID) REFERENCES Player(PlayerID)
);
CREATE TABLE Matchup (
    MatchupID INT AUTO_INCREMENT PRIMARY KEY,
    LeagueID INT,
    Week INT,
    Team1ID INT,
    Team2ID INT,
    Team1Score DECIMAL(5,2) DEFAULT 0,
    Team2Score DECIMAL(5,2) DEFAULT 0,
    WinnerTeamID INT,
    FOREIGN KEY (LeagueID) REFERENCES League(LeagueID),
    FOREIGN KEY (Team1ID) REFERENCES FantasyTeam(TeamID),
    FOREIGN KEY (Team2ID) REFERENCES FantasyTeam(TeamID),
    FOREIGN KEY (WinnerTeamID) REFERENCES FantasyTeam(TeamID)
);
CREATE TABLE ScoringRule (
    RuleID INT AUTO_INCREMENT PRIMARY KEY,
    Category VARCHAR(50),
    PointsPerUnit DECIMAL(5,2)
);

-- data insert
INSERT INTO User (Name, Email, PasswordHash)
VALUES
('Alice Johnson', 'alice@email.com', 'hash123'),
('Bob Smith', 'bob@email.com', 'hash456');

INSERT INTO League (Name, CommissionerID)
VALUES ('Champions League', 1);

INSERT INTO FantasyTeam (Name, UserID, LeagueID)
VALUES 
('Alice All-Stars', 1, 1),
('Bob Bombers', 2, 1);

INSERT INTO Player (Name, Position, RealTeam)
VALUES 
('Patrick Mahomes', 'QB', 'KC'),
('Christian McCaffrey', 'RB', 'SF'),
('Justin Jefferson', 'WR', 'MIN');

INSERT INTO Game (Week, Date, Season, HomeTeam, AwayTeam)
VALUES
(10, '2025-11-10', 2025, 'KC', 'LV'),
(10, '2025-11-11', 2025, 'SF', 'SEA');

INSERT INTO PlayerGameStat (PlayerID, GameID, PassingYards, RushingYards, Touchdowns, Interceptions)
VALUES
(1, 1, 350, 20, 3, 1),
(2, 2, 0, 120, 2, 0),
(3, 2, 0, 0, 1, 0);

INSERT INTO RosterSlot (TeamID, PlayerID, Week, IsActive)
VALUES
(1, 1, 10, TRUE),
(1, 2, 10, TRUE),
(2, 3, 10, TRUE);

INSERT INTO ScoringRule (Category, PointsPerUnit)
VALUES
('PassingYards', 0.04),
('RushingYards', 0.1),
('Touchdowns', 6),
('Interceptions', -2);

