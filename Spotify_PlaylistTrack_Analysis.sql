#1.SQL Project - Spotify PlaylistTrack Analysis 


create database Spotify_Playlist_Database;

use Spotify_Playlist_Database;


#CREATE TABLES
#User table

CREATE TABLE Users (
  user_id INT PRIMARY KEY,
  username VARCHAR(50),
  email VARCHAR(100),
  password VARCHAR(100),
  registration_date DATE
);

-- Playlist table
CREATE TABLE Playlists (
  playlist_id INT PRIMARY KEY,
  playlist_name VARCHAR(100),
  user_id INT,
  created_at DATE,
  FOREIGN KEY (user_id) REFERENCES Users(user_id)
);

-- Track table
CREATE TABLE Tracks (
  track_id INT PRIMARY KEY,
  track_name VARCHAR(100),
  artist_name VARCHAR(100),
  album_name VARCHAR(100),
  duration INT,
  release_date DATE
);

-- PlaylistTrack table
CREATE TABLE PlaylistTracks (
  playlist_id INT,
  track_id INT,
  position INT,
  FOREIGN KEY (playlist_id) REFERENCES Playlists(playlist_id),
  FOREIGN KEY (track_id) REFERENCES Tracks(track_id)
);

#INSERT VALUES IN TABLES
-- Insert values into Users table
INSERT INTO Users (user_id, username, email, password, registration_date)
VALUES
  (1, 'Riyan', 'Riyan@gmail.com', 'password123', '2022-01-10'),
  (2, 'Sanjay', 'Sanjay@yahoo.com', 'password456', '2022-02-15'),
  (3, 'Amit', 'Amit@gmail.com', 'password789', '2022-03-20'),
  (4, 'Sheetal', 'Sheetal@yahoo.com', 'password12', '2022-04-25'),
  (5, 'Maahir', 'Maahir@gmail.com', 'password34', '2022-05-30'),
  (6, 'Prayan', 'Prayan@gmail.com', 'password56', '2022-06-05'),
  (7, 'Samarth', 'Samarth@yahoo.com', 'password78', '2022-07-10'),
  (8, 'Briti', 'Briti@yahoo.com', 'password90', '2022-08-15'),
  (9, 'Aabheri', 'Aabheri@gmail.com', 'password123', '2022-09-20'),
  (10, 'Anvika', 'Anvika@yahoo.com', 'password12', '2022-10-25');

-- Insert values into Playlists table
INSERT INTO Playlists (playlist_id, playlist_name, user_id, created_at)
VALUES
  (1, 'My Favorites', 1, '2022-01-15'),
  (2, 'Road Trip Mix', 2, '2022-02-20'),
  (3, 'Party Hits', 3, '2022-03-25'),
  (4, 'Relaxing Melodies', 4, '2022-04-30'),
  (5, 'Late Night Vibes', 5, '2022-05-05'),
  (6, 'Workout Pump', 6, '2022-06-10'),
  (7, 'Chill Beats', 7, '2022-07-15'),
  (8, 'Study Jams', 8, '2022-08-20'),
  (9, 'Throwback Tunes', 9, '2022-09-25'),
  (10, 'Weekend Grooves', 10, '2022-10-30');

-- Insert values into Tracks table
INSERT INTO Tracks (track_id, track_name, artist_name, album_name, duration, release_date)
VALUES
  (1, 'Shape of You', 'Ed Sheeran', 'Ã· (Divide)', 233, '2017-01-06'),
  (2, 'Blinding Lights', 'The Weeknd', 'After Hours', 200, '2019-11-29'),
  (3, 'Dance Monkey', 'Tones and I', 'The Kids Are Coming', 209, '2019-08-29'),
  (4, 'Bad Guy', 'Billie Eilish', 'When We All Fall Asleep, Where Do We Go?', 194, '2019-03-29'),
  (5, 'Rockstar', 'Post Malone ft. 21 Savage', 'Beerbongs & Bentleys', 218, '2017-09-15'),
  (6, 'Happier', 'Ed Sheeran', 'Ã· (Divide)', 207, '2017-01-06'),
  (7, 'Save Your Tears', 'The Weeknd', 'After Hours', 223, '2019-11-29'),
  (8, 'Never Seen the Rain', 'Tones and I', 'The Kids Are Coming', 186, '2019-08-29'),
  (9, "When the Party's Over", 'Billie Eilish', 'When We All Fall Asleep', 194, '2019-03-29'),
  (10, 'Circles', 'Post Malone', "Hollywood's Bleeding", 215, '2019-09-03'),
  (11, 'Thinking Out Loud', 'Ed Sheeran', 'x', 281, '2014-06-20'),
  (12, "Can't Feel My Fac", 'The Weeknd', 'Beauty Behind the Madness', 213, '2015-06-08'),
  (13, 'Dance Monkey', 'Tones and I', 'The Kids Are Coming', 209, '2019-08-29'),
  (14, 'Ocean Eyes', 'Billie Eilish', "Don't Smile at Me", 180, '2016-11-18'),
  (15, 'Sunflower', 'Post Malone ft. Swae Lee', 'Spider-Man: Into the Spider-Verse', 158, '2018-10-18'),
  (16, 'Photograph', 'Ed Sheeran', 'x', 258, '2014-06-20'),
  (17, 'Starboy', 'The Weeknd ft. Daft Punk', 'Starboy', 230, '2016-11-24'),
  (18, 'Dance Monkey', 'Tones and I', 'The Kids Are Coming', 209, '2019-08-29'),
  (19, 'Lovely', 'Billie Eilish ft. Khalid', '13 Reasons Why (Season 2)', 200, '2018-04-19'),
  (20, 'Better Now', 'Post Malone', 'Beerbongs & Bentleys', 231, '2018-04-27');

  
-- Insert values into PlaylistTracks table
INSERT INTO PlaylistTracks (playlist_id, track_id, position)
VALUES
  (1, 1, 1),
  (1, 2, 2),
  (1, 3, 3),
  (1, 11, 4),
  (1, 13, 5),
  (2, 4, 1),
  (2, 5, 2),
  (2, 12, 3),
  (2, 14, 4),
  (3, 1, 1),
  (3, 3, 2),
  (3, 5, 3),
  (4, 2, 1),
  (4, 4, 2),
  (5, 1, 1),
  (5, 3, 2),
  (5, 5, 3),
  (5, 15, 4),
  (5, 16, 5),
  (5, 17, 6),
  (6, 2, 1),
  (6, 4, 2),
  (7, 1, 1),
  (7, 5, 2),
  (7, 18, 3),
  (8, 3, 1),
  (8, 4, 2),
  (9, 1, 1),
  (9, 2, 2),
  (9, 3, 3),
  (9, 4, 4),
  (9, 5, 5),
  (9, 19, 6),
  (9, 20, 7),
  (10, 1, 1),
  (10, 3, 2),
  (10, 5, 3);

select * from users;
select * from Playlists;
select * from Tracks;
select * from PlaylistTracks;



#Basic level

#1. Find all the distinct album names.


select distinct album_name
from Tracks;







#2. Who is the artist of song 'Never Seen the Rain'?


select artist_name
from Tracks
where track_name = 'Never Seen the Rain';







#3. Name all the user & email, who have registered with gmail id.


select user_id,
	   username,
	   email
from users
where email like '%@gmail.com';







#4. List the name of users along with registration dates, who have registered after April-22.


select * from Users;

select user_id, 
	   username,
	   registration_date
from Users
where registration_date >= '2022-05-01';







#5. Extract the name of tracks, artists, albums and release dates for tracks released in year 2017


select * from Tracks;

select track_id,
	   track_name,
	   artist_name,
	   album_name,
	   release_date
from Tracks
where Year(release_date) = 2017;






#6. Find the details of the users who have registed in between may and august.

select * from users; #5 - 8

select * 
from users
where month(registration_date) between 5 and 8;









#7. Count the number of playlists created by each user.


select * from Playlists;

select * from users;


select u.username, 
	   count(*)
from Playlists p
inner join Users u
	on p.user_id = u.user_id
group by p.user_id;







#8. Find the track names and their durations for a specific album in the Tracks table.


select * from Tracks;

create procedure Find_Track(in ablum varchar(100))
	select track_name,
			duration
	from Tracks
	where album_name = ablum;


call Find_Track("After Hours");


drop procedure Find_Track;


#9. Calculate the average duration of tracks in the Tracks table.



select avg(duration) as `Average Duration`
from Tracks;





#10. How many users have registered with yahoo.com id?


select * from users;

select count(*) as `Total User (yahoo.com)`
from users
where email like "%yahoo.com";








#Intermediate level

#1. Find the playlist names and the number of tracks in each playlist created by users whose email addresses end with '@gmail.com'.


select * from users;
select * from Playlists;
select * from PlaylistTracks;


select p.playlist_name,
	   count(pt.track_id) as `Total Number of Tracks`
from Playlists p
inner join PlaylistTracks pt 
	on pt.playlist_id = p.playlist_id
group by p.playlist_name;


select p.playlist_name,
	   count(pt.track_id) as `Total Number of Tracks`
from Playlists p
inner join PlaylistTracks pt 
	on pt.playlist_id = p.playlist_id
inner join Users u
	on u.user_id = p.user_id 
where u.email like '%@gmail.com'
group by p.playlist_name;





#2. Write a query to retrieve the usernames and email addresses of users who have created playlists with more than 5 tracks and an average track duration greater than 200 seconds.

select * from users;
select * from Playlists;
select * from Tracks;
select * from PlaylistTracks;


select u.username,
	   u.email 
from users u
inner join Playlists p 
	on p.user_id = u.user_id
inner join PlaylistTracks pt 
	on pt.playlist_id = p.playlist_id
group by pt.playlist_id
having count(pt.track_id) > 5;


select u.username,
	   u.email
from users u
inner join Playlists p 
	on p.user_id = u.user_id
inner join PlaylistTracks pt 
	on pt.playlist_id = p.playlist_id
inner join Tracks t
	on pt.track_id = t.track_id
group by pt.playlist_id
having count(pt.track_id) > 5 and avg(t.duration) > 200;




#3. Find the track and artist names of the tracks that have a duration greater than the average duration of all tracks in the 'Tracks' table.


select t.track_id,
	   t.track_name,
	   t.artist_name
from Tracks t
where t.duration > (
	select avg(t2.duration ) 
	from Tracks t2
);







#4. Find the users who have created playlists with tracks from all albums released in a specific year.


select * from users;
select * from Playlists;
select * from Tracks;
select * from PlaylistTracks;


create procedure find_user(in year Year)
	WITH albums_in_year AS (
    	SELECT DISTINCT album_name
    	FROM Tracks
    	WHERE YEAR(release_date) = year
	),
	user_album_counts AS (
    	SELECT 
        	u.user_id,
        	u.username,
        	u.email,
        	COUNT(DISTINCT t.album_name) AS albums_in_user_playlists
    	FROM Users u
    	JOIN Playlists p        
    		ON p.user_id = u.user_id
    	JOIN PlaylistTracks pt   
    		ON pt.playlist_id = p.playlist_id
    	JOIN Tracks t            
    		ON t.track_id = pt.track_id
    	WHERE YEAR(t.release_date) = year
    	GROUP BY u.user_id, u.username, u.email
	)
	SELECT uac.user_id, uac.username, uac.email
	FROM user_album_counts uac
	WHERE uac.albums_in_user_playlists = (
		SELECT COUNT(*) 
		FROM albums_in_year
	);


call find_user(2017);




drop procedure find_user;


#5. Name of playlist and their total durations, sorted by the number of tracks in descending order.


select * from users;
select * from Playlists;
select * from Tracks;
select * from PlaylistTracks;


select p.playlist_name,
	   count(*) as Total_tracks,
	   sum(t.duration) as Total_Duration
from Playlists p 
inner join PlaylistTracks pt
	on pt.playlist_id = p.playlist_id
inner join Tracks t
	on t.track_id = pt.track_id
group by p.playlist_id
order by count(*) desc;






#6. Find the playlists that have tracks with a duration longer than the average duration of all tracks.


select p.playlist_name
from Playlists p
inner join PlaylistTracks pt 
	on pt.playlist_id = p.playlist_id
inner join Tracks t
	on t.track_id  = pt.track_id
where t.duration  > (
	select avg(duration)
	from Tracks
)
group by p.playlist_name;






#7. Find the top 3 playlists with the most tracks.


select p.playlist_name,
	   count(*) as Total_Tracks
from Playlists p
inner join PlaylistTracks pt 
	on pt.playlist_id = p.playlist_id
inner join Tracks t
	on t.track_id  = pt.track_id
group by p.playlist_name
order by Total_Tracks Desc
limit 3;








#8. Calculate the average track duration for each user and display the results in descending order.

select * from users;
select * from Playlists;
select * from Tracks;
select * from PlaylistTracks;


select u.user_id,
	   u.username,
	   count(*) as Total_Tracks,
	   avg(t.duration) as average_track_duration
from Playlists p
inner join PlaylistTracks pt 
	on pt.playlist_id = p.playlist_id
inner join Tracks t
	on t.track_id  = pt.track_id
inner join Users u
	on u.user_id  = p.user_id 
group by u.username, u.user_id 
order by average_track_duration Desc;





#9. Find the track names and artist names of the tracks that are included in at least two different playlists.


select * from users;
select * from Playlists;
select * from Tracks;
select * from PlaylistTracks;

select t.track_id,
	   t.track_name,
	   t.artist_name,
	   count(pt.playlist_id) as track_in_different_playlists
from PlaylistTracks pt
inner join Tracks t
	on t.track_id = pt.track_id 
group by pt.track_id
having track_in_different_playlists >= 2;






#10.  Find the playlist names and the total duration of each playlist. Include only the playlists created by users who registered in the year 2022.

select * from users;

select p.playlist_name,
	   sum(t.duration) as Total_duration
from Playlists p
inner join Users u
	on u.user_id = p.user_id
inner join PlaylistTracks pt 
	on pt.playlist_id = p.playlist_id
inner join Tracks t
	on t.track_id  = pt.track_id
where Year(u.registration_date) = 2022
group by p.playlist_name;









#Advanced level

#1. Find the track names and artist names of the tracks that are included in playlists created by users who registered before the average registration date of all users.

select * from users;
select * from Playlists;
select * from Tracks;
select * from PlaylistTracks;


select t.track_name,
	   t.artist_name
from Playlists p
inner join Users u
	on u.user_id = p.user_id
inner join PlaylistTracks pt 
	on pt.playlist_id = p.playlist_id
inner join Tracks t
	on t.track_id  = pt.track_id
where u.registration_date < (
	select avg(u2.registration_date)
	from Users u2
)
group by t.track_name, t.artist_name;





#2. Use subquery to retrieve the names of users who have created playlists containing tracks from both the album 'After Hours' by The Weeknd and the album 
#   'When We All Fall Asleep, Where Do We Go?' by Billie Eilish.

select * from users;
select * from Playlists;
select * from Tracks;
select * from PlaylistTracks;


select t.track_id 
from Tracks t
where (t.album_name = 'After Hours' and t.artist_name = 'The Weeknd') or (t.album_name = 'When We All Fall Asleep, Where Do We Go?' and t.artist_name = 'Billie Eilish');


select pt.playlist_id,
  	   GROUP_CONCAT(t.artist_name)
from PlaylistTracks pt
inner join Tracks t
	on t.track_id = pt.track_id
where pt.track_id in (
	select t.track_id 
	from Tracks t
	where (t.album_name = 'After Hours' and t.artist_name = 'The Weeknd') or (t.album_name = 'When We All Fall Asleep, Where Do We Go?' and t.artist_name = 'Billie Eilish')
)
group by pt.playlist_id
having count(t.artist_name) = 2;


select u.username
from users u
inner join Playlists p
	on p.user_id = u.user_id
inner join PlaylistTracks pt
	on pt.playlist_id = p.playlist_id 
inner join Tracks t
	on t.track_id = pt.track_id 
where pt.track_id in (
	select t.track_id 
	from Tracks t
	where (t.album_name = 'After Hours' and t.artist_name = 'The Weeknd') 
		   or 
		  (t.album_name = 'When We All Fall Asleep, Where Do We Go?' and t.artist_name = 'Billie Eilish')
)
group by u.username
having count(t.artist_name) = 2;








#3. Write a SQL query to extract the name of top 3 users with the highest average track duration for their playlists.


select u.username,
	   p.playlist_name,
	   avg(t.duration) as average_track_duration
from Playlists p
inner join PlaylistTracks pt 
	on pt.playlist_id = p.playlist_id
inner join Tracks t
	on t.track_id  = pt.track_id
inner join Users u
	on u.user_id = p.user_id 
group by p.playlist_name, u.username
order by average_track_duration Desc
limit 3;







#4. Find the tracks that have a duration greater than the average duration of all tracks and rank them within their respective albums.


select t.track_id,
	   t.track_name,
	   t.duration,
	   Dense_Rank() over(partition by t.album_name order by t.duration Desc) as rank_in_album
from Tracks t
where t.duration > (
	select avg(t2.duration)
	from Tracks t2 
);







#5. Name the playlists along with the total number of tracks and the rank of the playlist based on the number of tracks.


select p.playlist_name,
	   count(*) as Total_Tracks,
	   Dense_Rank() over(order by count(*) desc) as rank_by_tracks
from Playlists p
inner join PlaylistTracks pt 
	on pt.playlist_id = p.playlist_id
inner join Tracks t
	on t.track_id  = pt.track_id
group by p.playlist_name
order by total_tracks desc;





#6. Find the users who have created playlists with the highest number of tracks from a specific artist.


select * from users;
select * from Playlists;
select * from Tracks;
select * from PlaylistTracks;


select t.artist_name, t.track_name, t.track_id 
from Tracks t
where t.artist_name = 'Ed Sheeran';


select u.username,
	   count(pt.playlist_id) as track_count
from Tracks t
inner join PlaylistTracks pt
	on pt.track_id = t.track_id
inner join Playlists p
	on p.playlist_id = pt.playlist_id
inner join Users u
	on u.user_id = p.user_id
where t.artist_name = 'Ed Sheeran'
group by u.username
order by track_count Desc;









#7. Write a SQL query to retrieve the topmost users who have created playlists with the highest number of unique tracks from a specific artist.


select u.username,
	   count(distinct pt.playlist_id) as unique_artist_tracks
from Tracks t
inner join PlaylistTracks pt
	on pt.track_id = t.track_id
inner join Playlists p
	on p.playlist_id = pt.playlist_id
inner join Users u
	on u.user_id = p.user_id
where t.artist_name = 'Ed Sheeran'
group by u.username
order by unique_artist_tracks Desc
limit 3;








#8. Find the tracks that have a duration greater than the average duration of all tracks in their respective albums.


select t.track_name,
    t.artist_name,
    t.album_name,
    t.duration
from Tracks t
where t.duration  > (
	select avg(t2.duration)
	from Tracks t2
	where t2.album_name = t.album_name
);







#9. Find name of the playlists along with the user who created them, sorted by the number of tracks in descending order and the username in ascending order.


select p.playlist_name,
	   u.username,
	   count(*) as total_tracks
from Playlists p
inner join Users u
	on p.user_id = u.user_id
inner join PlaylistTracks pt
	on pt.playlist_id = p.playlist_id
inner join Tracks t
	on t.track_id = pt.track_id 
group by p.playlist_name, u.username
order by total_tracks desc, u.username asc;





#10. Write a SQL query to retrieve the playlists along with the user who created them, and the position of the track with the longest duration within each playlist.

select playlist_name,
       username,
       total_tracks,
       total_duration,
	   Rank() over(order by total_duration Desc) as duration_rank
from (
	select p.playlist_name,
	   	   u.username,
	       count(*) as total_tracks,
	       sum(t.duration) as total_duration
	       from Playlists p
	   	   inner join Users u
	       		on p.user_id = u.user_id
	   	   inner join PlaylistTracks pt
	       		on pt.playlist_id = p.playlist_id
	   	   inner join Tracks t	
	   	   		on t.track_id = pt.track_id 
		   group by p.playlist_name, u.username
) as sub
ORDER BY duration_rank;










#Quiz

#Use subquery to extract names of the users who have created playlists containing tracks from the album '÷ (Divide)' by Ed Sheeran.


select * from users;
select * from Playlists;
select * from Tracks;
select * from PlaylistTracks;


select u.user_id,
	   u.username,
	   p.playlist_name
from Users u
inner join Playlists p
	on p.user_id = u.user_id
inner join PlaylistTracks pt
	on pt.playlist_id = p.playlist_id
inner join Tracks t
	on t.track_id = pt.track_id
where t.track_id in (
	select t2.track_id
	from Tracks t2
	where t2.album_name = 'Ã· (Divide)' and t.artist_name = 'Ed Sheeran'
);











