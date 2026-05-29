CREATE SCHEMA IF NOT EXISTS content AUTHORIZATION app;

SET search_path TO content, public;

CREATE TABLE IF NOT EXISTS film_work (
    id uuid PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT,
    creation_date FLOAT NOT NULL,
    rating FLOAT,   
    type TEXT NOT NULL,
    created timestamp with time zone,
    modified timestamp with time zone 
);

CREATE TABLE IF NOT EXISTS genre (
    id uuid PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT,
    created timestamp with time zone,
    modified timestamp with time zone
);

CREATE TABLE IF NOT EXISTS person (
    id uuid PRIMARY KEY,
    full_name TEXT NOT NULL,
    created timestamp with time zone,
    modified timestamp with time zone
);

CREATE TABLE IF NOT EXISTS genre_film_work (
    id uuid PRIMARY KEY,
    genre_id uuid NOT NULL,
    film_work_id uuid NOT NULL,
    created timestamp with time zone,
    FOREIGN KEY (genre_id) REFERENCES genre (id) ON DELETE CASCADE,
    FOREIGN KEY (film_work_id) REFERENCES film_work (id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS person_film_work (
    id uuid PRIMARY KEY,
    person_id uuid NOT NULL,
    film_work_id uuid NOT NULL,
    role TEXT,
    created timestamp with time zone,
    FOREIGN KEY (person_id) REFERENCES person (id) ON DELETE CASCADE,
    FOREIGN KEY (film_work_id) REFERENCES film_work (id) ON DELETE CASCADE 
);

CREATE INDEX IF NOT EXISTS film_work_rating_idx ON content.film_work (rating)
CREATE INDEX IF NOT EXISTS film_work_created_idx ON content.film_work (created)
CREATE UNIQUE INDEX IF NOT EXISTS genre_name_idx ON content.genre (name)