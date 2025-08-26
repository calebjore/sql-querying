/* Joins three tables to create master table */

SELECT t.Name AS SongName, a.Title AS AlbumTitle, m.Name AS MediaType, g.Name AS Genre, t.Composer, CONCAT(((t.Milliseconds / 1000) / 60),":",printf("%02d", ((t.Milliseconds / 1000) % 60))) AS Length, t.Bytes, t.UnitPrice
FROM Track t
LEFT JOIN Album a ON a.AlbumId = t.AlbumId
LEFT JOIN MediaType m ON m.MediaTypeId = t.MediaTypeId
LEFT JOIN Genre g ON g.GenreId = t.GenreId
ORDER BY t.Milliseconds