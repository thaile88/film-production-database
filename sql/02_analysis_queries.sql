-- Five original analysis queries from report appendix 2.
/*-------------Query 1-------------*/
USE FilmProductionDB;
SELECT YEAR(ReleaseDate) AS Release_Year,
       COUNT(*) AS Total_Films
FROM FILM
GROUP BY YEAR(ReleaseDate)
ORDER BY Release_Year ASC;
/*---------------------------------*/

/*-------------Query 2-------------*/
USE FilmProductionDB;
SELECT D.DirectorName,
       COUNT(FD.FilmID) AS Total_Films_Directed
FROM DIRECTOR D
INNER JOIN FILM_DIRECTOR FD
ON D.DirectorID = FD.DirectorID
GROUP BY D.DirectorName
ORDER BY Total_Films_Directed DESC;
/*---------------------------------*/

/*-------------Query 3-------------*/
USE FilmProductionDB;
SELECT P.CompanyName,
       AVG(U.Rating) AS Avg_Rating
FROM PRODUCTION_COMPANY P
INNER JOIN FILM F
ON P.CompanyID = F.CompanyID
INNER JOIN USER_REVIEW U
ON F.FilmID = U.FilmID
GROUP BY P.CompanyName
ORDER BY Avg_Rating DESC;
/*---------------------------------*/

/*-------------Query 4-------------*/
USE FilmProductionDB;
SELECT D.DirectorName,
       COUNT(FD.FilmID) AS Total_Films
FROM DIRECTOR D
INNER JOIN FILM_DIRECTOR FD
ON D.DirectorID = FD.DirectorID
GROUP BY D.DirectorName
HAVING COUNT(FD.FilmID) > 1
ORDER BY Total_Films DESC;
/*---------------------------------*/

/*-------------Query 5-------------*/
USE FilmProductionDB;
SELECT FilmTitle, Budget
FROM FILM
WHERE Budget > (
    SELECT AVG(Budget)
    FROM FILM
)
ORDER BY Budget DESC;
/*---------------------------------*/
