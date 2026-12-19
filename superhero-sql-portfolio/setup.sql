-- Create a database and connect to it -- 
CREATE DATABASE superhero_box_office;

-- The psql command used in the terminal to connect -- 
\c superhero_box_office;

-- Create a table for superhero movies --
CREATE TABLE superhero_movies (
    "Film" VARCHAR(255),
    "U.S. Release Date" DATE,
    "Domestic Box Office" DOUBLE PRECISION,
    "International Box Office" DOUBLE PRECISION,
    "Worldwide Box Office" DOUBLE PRECISION,
    "Budget" DOUBLE PRECISION,
    "MCU" BOOLEAN,
    "Phase" INTEGER,
    "Distributor" VARCHAR(255),
    "MPAA Rating" VARCHAR(255),
    "Character Family" VARCHAR(255),
    "RT Score" INTEGER,
    "Inflation Adjusted Worldwide Box Office" DOUBLE PRECISION,
    "Inflation Adjusted Budget" DOUBLE PRECISION,
    "2.5 x Adjusted Budget" DOUBLE PRECISION,
    "Break Even" VARCHAR(255),
    PRIMARY KEY ("Film")
);

-- Import the cleaned csv file into the superhero_movies table using the psql terminal command below --
\copy superhero_movies FROM 'path/to/superhero_movies_cleaned.csv' WITH (FORMAT csv, HEADER true);

-- Sanity check to ensure the data was imported correctly --
SELECT * FROM superhero_movies LIMIT 10;

SELECT "Film" FROM superhero_movies;
