-- =============================================================
-- Project   : BookMyShow Ticketing Platform
-- File      : sample_data.sql
-- Desc      : DML — Sample data for all 4 tables
-- MySQL     : 8.0+
-- =============================================================

USE bookmyshow_db;

-- =============================================================
-- Table 1: theatres (3 rows)
-- =============================================================
INSERT INTO theatres (theatre_id, name, address, city) VALUES
(1, 'PVR: Orion Mall',            'Rajajinagar',           'Bengaluru'),
(2, 'INOX: Forum Mall',           'Koramangala',           'Bengaluru'),
(3, 'Cinepolis: Royal Meenakshi', 'Bannerghatta Road',     'Bengaluru');

-- =============================================================
-- Table 2: screens (3 rows per theatre)
-- =============================================================
INSERT INTO screens (screen_id, theatre_id, screen_name, capacity) VALUES
-- PVR: Orion Mall
(1, 1, 'Screen 1', 200),
(2, 1, 'Screen 2', 150),
(3, 1, 'Screen 3', 120),
-- INOX: Forum Mall
(4, 2, 'Screen 1', 180),
(5, 2, 'Screen 2', 130),
(6, 2, 'Screen 3', 110),
-- Cinepolis: Royal Meenakshi
(7, 3, 'Screen 1', 160),
(8, 3, 'Screen 2', 140),
(9, 3, 'Screen 3', 100);

-- =============================================================
-- Table 3: movies (3 rows)
-- =============================================================
INSERT INTO movies (movie_id, title, certification, duration_mins, genre) VALUES
(1, 'Dasara',                   'UA', 175, 'Action/Drama'),
(2, 'Avatar: The Way of Water', 'UA', 192, 'Sci-Fi/Adventure'),
(3, 'Jawan',                    'UA', 169, 'Action/Thriller');

-- =============================================================
-- Table 4: shows (9 rows across theatres, dates, timings)
-- =============================================================
INSERT INTO shows (show_id, movie_id, screen_id, show_date, show_time,
                   language, format, audio_spec, video_spec, price) VALUES
-- PVR: Orion Mall (theatre_id=1) — Screen 1 — Dasara (Telugu)
(1, 1, 1, '2024-09-25', '10:00:00', 'Telugu',  '2D', 'Dolby 7.1', 'HD',  200.00),
(2, 1, 1, '2024-09-25', '14:30:00', 'Telugu',  '2D', 'Dolby 7.1', 'HD',  200.00),
(3, 1, 1, '2024-09-25', '19:00:00', 'Telugu',  '2D', 'Dolby 7.1', 'HD',  220.00),
-- PVR: Orion Mall (theatre_id=1) — Screen 2 — Avatar (English 3D)
(4, 2, 2, '2024-09-25', '11:00:00', 'English', '3D', 'ATMOS',     '4K',  350.00),
(5, 2, 2, '2024-09-25', '15:30:00', 'English', '3D', 'ATMOS',     '4K',  350.00),
-- PVR: Orion Mall (theatre_id=1) — Screen 3 — Avatar (Hindi 2D)
(6, 2, 3, '2024-09-25', '10:30:00', 'Hindi',   '2D', 'Dolby 7.1', 'HD',  250.00),
-- INOX: Forum Mall (theatre_id=2) — Screen 1 — Jawan (Hindi)
(7, 3, 4, '2024-09-25', '09:30:00', 'Hindi',   '2D', 'Dolby 5.1', 'HD',  220.00),
(8, 3, 4, '2024-09-25', '13:00:00', 'Hindi',   '2D', 'Dolby 5.1', 'HD',  220.00),
-- INOX: Forum Mall (theatre_id=2) — Screen 2 — Jawan (Tamil)
(9, 3, 5, '2024-09-25', '18:00:00', 'Tamil',   '2D', 'Dolby 7.1', 'HD',  230.00);
