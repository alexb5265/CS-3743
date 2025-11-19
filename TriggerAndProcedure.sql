-- trigger
DELIMITER $$
CREATE TRIGGER trg_CalculateFantasyPoints
BEFORE INSERT ON PlayerGameStat
FOR EACH ROW
BEGIN
    DECLARE passPts DECIMAL(5,2);
    DECLARE rushPts DECIMAL(5,2);
    DECLARE tdPts DECIMAL(5,2);
    DECLARE intPts DECIMAL(5,2);

    SELECT PointsPerUnit INTO passPts FROM ScoringRule WHERE Category = 'PassingYards';
    SELECT PointsPerUnit INTO rushPts FROM ScoringRule WHERE Category = 'RushingYards';
    SELECT PointsPerUnit INTO tdPts   FROM ScoringRule WHERE Category = 'Touchdowns';
    SELECT PointsPerUnit INTO intPts  FROM ScoringRule WHERE Category = 'Interceptions';

    SET NEW.FantasyPoints = (NEW.PassingYards * passPts)
	+ (NEW.RushingYards * rushPts)
    + (NEW.Touchdowns * tdPts)
    + (NEW.Interceptions * intPts);
END$$
DELIMITER ;

-- procedure
DELIMITER $$

CREATE PROCEDURE GetTopTeams(IN league INT, IN week INT, IN topN INT)
BEGIN
    SELECT t.Name AS TeamName, SUM(s.FantasyPoints) AS TotalPoints
    FROM FantasyTeam t
    JOIN RosterSlot r ON t.TeamID = r.TeamID
    JOIN PlayerGameStat s ON r.PlayerID = s.PlayerID
    JOIN Game g ON s.GameID = g.GameID
    WHERE t.LeagueID = league AND g.Week = week
    GROUP BY t.TeamID
    ORDER BY TotalPoints DESC
    LIMIT topN;
END$$
DELIMITER ;