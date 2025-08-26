/* uses a CTE and window functions to calculate each song's rank within its genre 
when sorted by length, and the length of the next longest song */

WITH LengthTable AS (
    SELECT t.TrackId, CONCAT(((t.Milliseconds / 1000) / 60),":",printf("%02d", ((t.Milliseconds / 1000) % 60))) AS Length
    FROM Track t
)

SELECT t.Name AS SongName, a.Title AS AlbumTitle, g.Name AS Genre, l.Length, LEAD(l.Length) OVER(PARTITION BY g.Name ORDER BY t.Milliseconds) AS NextInGenre, RANK() OVER (PARTITION BY g.Name ORDER BY t.Milliseconds) AS RankInGenre
FROM Track t
LEFT JOIN Album a ON a.AlbumId = t.AlbumId
LEFT JOIN Genre g ON g.GenreId = t.GenreId
LEFT JOIN LengthTable l ON t.trackId = l.trackId
ORDER BY t.Milliseconds