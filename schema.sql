
CREATE TABLE playlists(
  id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
  name VARCHAR (50) NOT NULL,
  creator_username VARCHAR (50) NOT NULL,
  mood ENUM('study','gym','chill','road_trip','party') NOT NULL,
  visibility ENUM('Publique','privée') DEFAULT ('Publique') NOT NULL,
  created_at DATE DEFAULT ( CURRENT_DATE())
);


CREATE TABLE morceaux (
  id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
  title VARCHAR (50) NOT NULL,
  artist VARCHAR (50) NOT NULL,
  genre VARCHAR (50) NOT NULL ,
  duration_seconds INT NOT NULL CHECK (duration_seconds>0),
  release_year INT,
  play_count INT NOT NULL CHECK(play_count>=0) DEFAULT(0),
  added_at DATE DEFAULT(CURRENT_DATE()),
  playlist_id INT NOT NULL ,

FOREIGN KEY(playlist_id)
REFERENCES playlists (id)
ON DELETE CASCADE
);


