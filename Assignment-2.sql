-- Moderate level --

--  1. Distinct Sports Alphabetically --

SELECT DISTINCT Sport
FROM Olympics
ORDER BY Sport ASC;

-- 2. Top Oldest Athletes --

SELECT TOP 10 Name, Age, Sport
FROM Olympics
WHERE Age IS NOT NULL
ORDER BY Age DESC;

-- 3. Athletes age Between 20 and 25 (Descending) --

SELECT Name, Age, Sport
FROM Olympics
WHERE Age BETWEEN 20 AND 25
ORDER BY Age DESC;

-- 4. Distinct Countries(NOC) After 2000 --

SELECT DISTINCT NOC
FROM Olympics
WHERE Year > 2000
ORDER BY NOC;

-- 5. First 15 Records (Athletics or Swimming) --

SELECT TOP 15 *
FROM Olympics
WHERE Sport IN ('Athletics', 'Swimming');

-- 6. Athelets Whose Name Starts With 'A' --

SELECT Name, Sport, Team
FROM Olympics
WHERE Name LIKE 'A%';

-- 7. Medal Winners Orders By Year -- 

SELECT Name, Year, Sport, Medal
FROM Olympics
WHERE Medal IS NOT NULL
ORDER BY Year ASC;

-- 8. Events Containing "Freestyle" --

SELECT DISTINCT Event
FROM Olympics
WHERE Event LIKE '%Freestyle%';

-- Intermediate level --

-- 9. Gold Medal in Athletics or Swimming (Distinct Names) --

SELECT DISTINCT Name
FROM Olympics
WHERE Medal = 'Gold'
AND Sport IN ('Athletics', 'Swimming');

-- 10.  Top 20 Athletes By Height (Between 180-200 cm)

SELECT TOP 20 Name, Height, Sport
FROM Olympics
WHERE Height BETWEEN 180 AND 200
ORDER BY Height DESC;

-- 11. Perticipated Between 1996-2016 (USA, CHN, IND)

SELECT Name, Year, NOC, Sport
FROM Olympics
WHERE Year BETWEEN 1996 AND 2016
AND NOC IN ('USA', 'CHN', 'IND');

-- 12. Sport Not Athetics AND Medal Silver (Year Desc) --

SELECT *
FROM Olympics
WHERE Sport <> 'Athletics'
AND Medal = 'Silver'
ORDER BY Year DESC;

-- 13. Distinct Olympic Games Where Team Contains "United" --

SELECT DISTINCT Games
FROM Olympics
WHERE Team LIKE '%United%';

-- 14. Latest 10 Medal Winners in Winters Olympics --

SELECT TOP 10 Name, Year, Season, Medal
FROM Olympics
WHERE Season = 'Winter'
AND Medal IS NOT NULL
ORDER BY Year DESC;

-- 15. Name Contaning 'Singh' or 'Kumar' After 2010 --

SELECT Name, Year, Sport
FROM Olympics
WHERE (Name LIKE '%Singh%' OR Name LIKE '%Kumar%')
AND Year > 2010;

-- 16. Top 5 Most Recent Gold Medal Events --

SELECT TOP 5 Event, Year, Name
FROM Olympics
WHERE Medal = 'Gold'
ORDER BY Year DESC;

-- 17. Distinct Sports (Age 30-40 & Bronze)

SELECT DISTINCT Sport
FROM Olympics
WHERE Age BETWEEN 30 AND 40
AND Medal = 'Bronze';

-- 18. Boxing, Wrestling, Judo (2000-2020) Ordered Weight --

SELECT Name, Sport, Year, Weight
FROM Olympics
WHERE Sport IN ('Boxing', 'Wrestling', 'Judo')
AND Year BETWEEN 2000 AND 2020
ORDER BY Weight ASC;

-- 19. Top 10 Tallest European Medal Winners --

SELECT TOP 10 Name, Height, NOC, Medal
FROM Olympics
WHERE NOC IN ('FRA','GER','ITA','ESP','GBR','RUS','NED','SWE','NOR','POL')
AND Medal IS NOT NULL
ORDER BY Height DESC;

-- 20. Summer Olympics + Relay + After 2008 --

SELECT Name, Year, Event, Season
FROM Olympics
WHERE Season = 'Summer'
AND Event LIKE '%Relay%'
AND Year > 2008
ORDER BY Year ASC, Name ASC;

-- 21. Distinct Names-Gold Medal & Event Starts With 'Men' --

SELECT DISTINCT Name
FROM Olympics
WHERE Medal = 'Gold'
AND Event LIKE 'Men%';

-- 22. Last 15 Records (Gold or Silver & Age 18-23) --

SELECT TOP 15 *
FROM Olympics
WHERE Medal IN ('Gold', 'Silver')
AND Age BETWEEN 18 AND 23
ORDER BY Year DESC;
