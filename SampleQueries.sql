-- create new values

INSERT INTO FantasyTeam (Name, UserID, LeagueID)
VALUES ('New Team', 1, 1);

-- get all players with recent game stats
SELECT p.Name, p.Position, g.Week, g.Season, s.FantasyPoints
FROM Player p
JOIN PlayerGameStat s ON p.PlayerID = s.PlayerID
JOIN Game g ON s.GameID = g.GameID;

-- update a player team
UPDATE Player
SET RealTeam = 'BUF'
WHERE Name = 'Justin Jefferson';

-- delete fantasy team 
DELETE FROM FantasyTeam WHERE Name = 'New Team';

-- total fantasy points per team for week
SELECT 
    t.Name AS TeamName,
    SUM(s.FantasyPoints) AS TotalPoints
FROM FantasyTeam t
JOIN RosterSlot r ON t.TeamID = r.TeamID
JOIN PlayerGameStat s ON r.PlayerID = s.PlayerID
JOIN Game g ON s.GameID = g.GameID
WHERE g.Week = 10
GROUP BY t.TeamID;
