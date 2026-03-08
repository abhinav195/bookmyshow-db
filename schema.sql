-- =============================================================
-- Project   : BookMyShow Ticketing Platform
-- File      : schema.sql
-- Desc      : DDL — Creates the database and all tables
-- MySQL     : 8.0+
-- =============================================================

-- Step 1: Create and select the database
CREATE DATABASE IF NOT EXISTS bookmyshow_db;
USE bookmyshow_db;

-- =============================================================
-- Table 1: theatres
-- Stores cinema hall details
-- =============================================================
CREATE TABLE theatres (
    theatre_id   INT UNSIGNED      NOT NULL AUTO_INCREMENT,
    name         VARCHAR(100)      NOT NULL,
    address      VARCHAR(255)      NOT NULL,
    city         VARCHAR(100)      NOT NULL,
    PRIMARY KEY (theatre_id)
);

-- =============================================================
-- Table 2: screens
-- Each screen belongs to one theatre
-- =============================================================
CREATE TABLE screens (
    screen_id    INT UNSIGNED      NOT NULL AUTO_INCREMENT,
    theatre_id   INT UNSIGNED      NOT NULL,
    screen_name  VARCHAR(50)       NOT NULL,
    capacity     SMALLINT UNSIGNED NOT NULL,
    PRIMARY KEY (screen_id),
    CONSTRAINT fk_screen_theatre
        FOREIGN KEY (theatre_id)
        REFERENCES theatres(theatre_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    INDEX idx_screen_theatre (theatre_id)
);

-- =============================================================
-- Table 3: movies
-- Stores movie metadata — NOT duplicated per show
-- =============================================================
CREATE TABLE movies (
    movie_id      INT UNSIGNED      NOT NULL AUTO_INCREMENT,
    title         VARCHAR(150)      NOT NULL,
    certification ENUM('U','UA','A','S') NOT NULL DEFAULT 'UA',
    duration_mins SMALLINT UNSIGNED NOT NULL,
    genre         VARCHAR(50),
    PRIMARY KEY (movie_id)
);

-- =============================================================
-- Table 4: shows
-- One row = one scheduled screening
-- Links a movie to a screen on a specific date + time
-- =============================================================
CREATE TABLE shows (
    show_id      INT UNSIGNED      NOT NULL AUTO_INCREMENT,
    movie_id     INT UNSIGNED      NOT NULL,
    screen_id    INT UNSIGNED      NOT NULL,
    show_date    DATE              NOT NULL,
    show_time    TIME              NOT NULL,
    language     VARCHAR(30)       NOT NULL,
    format       ENUM('2D','3D','IMAX','4DX') NOT NULL DEFAULT '2D',
    audio_spec   VARCHAR(50),
    video_spec   VARCHAR(50),
    price        DECIMAL(6,2)      NOT NULL,
    PRIMARY KEY (show_id),
    CONSTRAINT fk_show_movie
        FOREIGN KEY (movie_id)
        REFERENCES movies(movie_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    CONSTRAINT fk_show_screen
        FOREIGN KEY (screen_id)
        REFERENCES screens(screen_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    -- Prevents two movies in the same screen at the same date+time
    UNIQUE KEY uq_screen_slot (screen_id, show_date, show_time),
    -- Optimises the P2 query (filter by date + screen)
    INDEX idx_show_date_screen (show_date, screen_id),
    INDEX idx_show_movie       (movie_id)
);
