-- Niveau 1 — Lire

-- voir tout le catalogue
SELECT * FROM morceaux
-- voir le titre et l'artiste de chaque morceau
SELECT title,artist FROM morceaux
-- voir les playlists avec leur mood
SELECT name,mood FROM playlists
-- voir les genres, sans doublon
SELECT DISTINCT genre FROM morceaux


-- Niveau 2 — Filtrer
-- voir les morceaux de Rap
SELECT * FROM morceaux WHERE genre='rap'
-- voir les morceaux d'un artiste précis
SELECT * FROM morceaux WHERE artist='chiwahed'
-- voir les morceaux de plus de 4 minutes
SELECT * FROM morceaux WHERE duration_seconds>60*4
-- voir les morceaux sortis entre 2020 et 2024
SELECT *FROM morceaux WHERE release_year BETWEEN 2020 and 2024
-- cherche les titres qui contiennent « n »
SELECT * FROM morceaux WHERE title LIKE '%n%'
-- voir le chaabi, le rock et le rap en une seule requête
SELECT * FROM morceaux WHERE genre IN ('chaabi','rock','rap')
-- les playlists privées au mood study
SELECT * FROM playlists WHERE visibility=0 AND mood='study'


-- Niveau 3 — Trier et limiter
-- voir les morceaux du plus récent au plus ancien
SELECT * FROM morceaux
ORDER BY release_year DESC
-- voir le Top 5 des morceaux les plus écoutés
SELECT * FROM morceaux ORDER BY play_count DESC LIMIT 5 
--  voir les 3 morceaux les plus courts
SELECT * FROM morceaux ORDER BY duration_seconds ASC LIMIT 3
--  voir les morceaux triés:
-- par genre
SELECT * FROM morceaux ORDER BY genre ASC
-- par titre
SELECT * FROM morceaux ORDER BY title ASC

--  voir les 10 derniers morceaux ajoutés
SELECT * FROM morceaux ORDER BY added_at DESC LIMIT 10

-- Niveau 4 — Calculer
-- connaître le nombre total de morceaux
SELECT COUNT(title) AS titles FROM morceaux;
-- connaître la durée moyenne:
-- en secondes :
SELECT AVG(duration_seconds) AS duration_sec FROM morceaux
-- en minutes :
SELECT ROUND(AVG(duration_seconds/60)) AS duration_min FROM morceaux
-- connaître la durée du morceau le plus long et du plus court
SELECT MAX(duration_seconds) AS maxDuration FROM morceaux
SELECT MIN(duration_seconds) AS minDuration FROM morceaux
-- connaître le total des écoutes de la plateforme
SELECT SUM(play_count) AS totalPlays FROM morceaux
-- connaître la durée totale du catalogue en minutes
SELECT ROUND(SUM(duration_seconds/60)) AS totalDurationMIN FROM morceaux
-- savoir combien de morceaux contient la playlist n°1
SELECT COUNT (title) FROM morceaux WHERE playlist_id=1


-- Niveau 5 — Regrouper

-- connaître le nombre de morceaux par genre
SELECT genre , COUNT(title) AS total FROM morceaux GROUP BY genre
-- connaître les écoutes par artiste, du plus au moins écouté
SELECT artist, SUM(play_count) AS Played FROM morceaux GROUP BY artist ORDER BY Played DESC 
-- voir les genres qui ont au moins 3 morceaux
SELECT genre , COUNT(*) AS total_genre FROM morceaux GROUP BY genre HAVING (total_genre >=3)
-- connaître le nombre de morceaux de chaque playlist
SELECT playlist_id , COUNT(*)  AS TotalSongs FROM morceaux GROUP BY  playlist_id
-- voir les playlists d'au moins 5 morceaux
SELECT playlist_id , COUNT(*)  AS TotalSongs FROM morceaux GROUP BY  playlist_id HAVING (TotalSongs>=5)