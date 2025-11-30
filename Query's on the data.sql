-- Listing all actors with their directors
SELECT title AS film, directors.name AS director FROM films 
JOIN directors ON films.director_id = directors.director_id;



--Listing all actors in each film
SELECT title AS film, actors.name AS actor FROM film_actors
JOIN films ON film_actors.film_id = films.film_id
JOIN actors ON film_actors.actor_id = actors.actor_id
ORDER BY title

-- Listing all films and show actors even if some films have no actors
SELECT title AS film,actors.name AS actor FROM films
LEFT JOIN film_actors ON films.film_id = film_actors.film_id
LEFT JOIN actors ON film_actors.actor_id = actors.actor_id
ORDER BY films.title;



-- Average rating per film
SELECT 
    films.title,
    AVG(ratings.score) AS avg_rating
FROM films
LEFT JOIN ratings ON films.film_id = ratings.film_id
GROUP BY films.title
ORDER BY films.title;

-- List films and ratings even if some films have no ratings
SELECT 
    films.title,
    ratings.score,
    ratings.user_id
FROM films
LEFT JOIN ratings
    ON films.film_id = ratings.film_id
ORDER BY films.title;

