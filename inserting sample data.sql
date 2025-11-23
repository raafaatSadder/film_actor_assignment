INSERT INTO directors(name) 
VALUES
('David Fincher'),
('Ribley Scott'),
('steven Spielderg');


INSERT INTO films (title, director_id)
VALUES
('Inception', 2),     
('Jurassic Park', 1), 
('arcain', 2),
('Interstellar', 2);  





INSERT INTO actors (name)
VALUES
('Leonardo DiCaprio'),
('Sam Neill'),
('Matthew McConaughey'),
('Elliot Page');


INSERT INTO film_actors (film_id,actor_id)
VALUES

(1,1),
(1,4),
(2,2),
(3,3);


INSERT INTO users (username)
VALUES
('alice'),
('bob');

select * from users

INSERT INTO ratings (user_id, film_id, score)
VALUES
(1, 1, 5), 
(1, 3, 4), 
(2, 3, 1),
(2, 2, 3);  



