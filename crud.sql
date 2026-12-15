-- ajouter un nouveau morceau
INSERT INTO morceaux (title,artist,genre,duration_seconds,release_year,playlist_id)
VALUES ('new song','tif','rap',20,2002,2)

-- update nombre d'écoute
UPDATE morceaux
SET play_count = play_count + 1 
WHERE id=1


-- delete a song
DELETE FROM morceaux
WHERE id=2