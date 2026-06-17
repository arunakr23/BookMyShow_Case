-- SQLBook: Code
CREATE DATABASE IF NOT EXISTS bookmyshow_case;
USE bookmyshow_case;

CREATE TABLE theatre (
    theatre_id INT AUTO_INCREMENT PRIMARY KEY,
    theatre_name VARCHAR(200) NOT NULL,
    city VARCHAR(100),
    address VARCHAR(255)
);

CREATE TABLE movie (
    movie_id INT AUTO_INCREMENT PRIMARY KEY,
    movie_name VARCHAR(200) NOT NULL,
    language VARCHAR(50),
    format VARCHAR(20),
    certificate VARCHAR(10),
    duration_minutes INT
);

CREATE TABLE screen (
    screen_id INT AUTO_INCREMENT PRIMARY KEY,
    theatre_id INT NOT NULL,
    screen_name VARCHAR(50),
    capacity INT,
    FOREIGN KEY (theatre_id)
        REFERENCES theatre(theatre_id)
);

CREATE TABLE show_schedule (
    show_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    movie_id INT NOT NULL,
    screen_id INT NOT NULL,
    show_date DATE NOT NULL,
    start_time TIME NOT NULL,
    end_time TIME NOT NULL,

    FOREIGN KEY (movie_id)
        REFERENCES movie(movie_id),

    FOREIGN KEY (screen_id)
        REFERENCES screen(screen_id)
);