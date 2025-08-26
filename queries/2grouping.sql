/* Uses a Continuing Table Expression and custom integer formatting to 
return average song length by genre */

WITH TimeByGenre AS (
    SELECT g.Name AS GenreName, g.GenreId, ROUND(AVG(t.Milliseconds), 0) AS AvgMilliseconds
    FROM Track t
    LEFT JOIN Genre g ON g.GenreId = t.GenreId
    GROUP BY GenreName
)

SELECT tbg.GenreName AS Genre, CONCAT(CAST(((tbg.AvgMilliseconds / 1000) / 60) AS INT),":",printf("%02d", ((tbg.AvgMilliseconds / 1000) % 60))) AS "Average Length", COUNT(tbg.GenreName) AS Total
FROM Track t
LEFT JOIN TimeByGenre tbg ON tbg.GenreId = t.GenreId
GROUP BY tbg.GenreName