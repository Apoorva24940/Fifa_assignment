# Activating the database
use school_db;
# Number of players are there in the dataset
SELECT COUNT(*) AS total_players
FROM fifa;
# Number of nationalities these players belong to
SELECT COUNT(DISTINCT Nationality) AS total_nationalities
FROM fifa;
# total wage given to all players and the average and standard deviation
SELECT SUM(Wage) AS total_wage,
       AVG(Wage) AS avg_wage,
       STDDEV(Wage) AS stddev_wage
FROM fifa;
# nationality that has the highest number of players and Top 3 nationalities
SELECT Nationality, COUNT(*) AS player_count
FROM fifa
GROUP BY Nationality
ORDER BY player_count DESC
LIMIT 3; 
#Displaying the information of player who has the highest wage and the lowest wage
# Highest
SELECT Name, Wage
FROM fifa
ORDER BY Wage DESC
LIMIT 1;

# Lowest
SELECT Name, Wage
FROM fifa
ORDER BY Wage ASC
LIMIT 1;

# The player having the best overall rating and Worst overall rating
# Best
SELECT Name, Overall
FROM fifa
ORDER BY Overall DESC
LIMIT 1;

# Worst
SELECT Name, Overall
FROM fifa
ORDER BY Overall ASC
LIMIT 1;

# Club having the highest total of overall rating and highest average of overall rating
# Highest total
SELECT Club, SUM(Overall) AS total_rating
FROM fifa
GROUP BY Club
ORDER BY total_rating DESC
LIMIT 1;

# Highest average
SELECT Club, AVG(Overall) AS avg_rating
FROM fifa
GROUP BY Club
ORDER BY avg_rating DESC
LIMIT 1;

# Top 5 clubs based on average rating of their players
SELECT Club, AVG(Overall) AS avg_rating
FROM fifa
GROUP BY Club
ORDER BY avg_rating DESC
LIMIT 5;

# Distribution of players whose preferred foot is left vs right
SELECT Preferred_Foot, COUNT(*) AS count
FROM fifa
GROUP BY Preferred_Foot;

# Luckiest jersey number(highest avg overall rating)
SELECT Jersey_Number, AVG(Overall) AS avg_rating
FROM fifa
GROUP BY Jersey_Number
ORDER BY avg_rating DESC
LIMIT 1;

# Frequency distribution of nationalities among players whose club name starts with M
SELECT Nationality, COUNT(*) AS player_count
FROM fifa
WHERE Club LIKE 'M%'
GROUP BY Nationality
ORDER BY player_count DESC;

# No. of players who joined between 20 May 2018 and 10 April 2019 (inclusive)
SELECT COUNT(*) AS players_joined
FROM fifa
WHERE STR_TO_DATE(Joined, '%d-%m-%Y')
      BETWEEN '2018-05-20' AND '2019-04-10';

# No. of players who joined date wise
SELECT Joined, COUNT(*) AS players_count
FROM fifa
GROUP BY Joined
ORDER BY Joined;

# NO. of players who joined yearly
SELECT 
    YEAR(STR_TO_DATE(Joined, '%d-%m-%Y')) AS join_year,
    COUNT(*) AS players_count
FROM
    fifa
GROUP BY join_year
ORDER BY join_year;













