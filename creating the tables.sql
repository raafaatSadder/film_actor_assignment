CREATE TABLE directors (
    director_id serial PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);
CREATE TABLE films (
    film_id serial PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    director_id INT,
    FOREIGN KEY (director_id) REFERENCES directors(director_id)
);
CREATE TABLE actors(
	actor_id serial PRIMARY KEY,
	name VARCHAR(100) NOT NULL
);
CREATE TABLE film_actors(
	film_id INT,
	actor_id INT,
	Primary KEY (film_id,actor_id),
	FOREIGN KEY (film_id) REFERENCES films(film_id),
	FOREIGN KEY (actor_id) REFERENCES actor(actor_id)
);

CREATE TABLE users (
	user_id serial PRIMARY KEY,
	username VARCHAR(100) NOT NULL
);

CREATE TABLE ratings(
	rating_id serial PRIMARY KEY,
	user_id INT,
	film_id INT,
	Score INT CHECK (score BETWEEN 1 and 5 ),
	FOREIGN KEY (film_id) REFERENCES films(film_id),
	FOREIGN KEY (user_id) REFERENCES users(user_id)
	UNIQUE (user_id, film_id)
)







