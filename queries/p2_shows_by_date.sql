-- =============================================================
-- Project   : BookMyShow Ticketing Platform
-- File      : queries/p2_shows_by_date.sql
-- Desc      : P2 — List all shows on a given date at a given
--             theatre with movie name, certification, language,
--             format, audio/video specs and show timings.
-- MySQL     : 8.0+
-- =============================================================

USE bookmyshow_db;

-- =============================================================
-- Replace theatre_id and show_date values to filter as needed
-- theatre_id = 1  → PVR: Orion Mall
-- theatre_id = 2  → INOX: Forum Mall
-- theatre_id = 3  → Cinepolis: Royal Meenakshi
-- =============================================================

SELECT
    t.name              AS theatre_name,
    sc.screen_name,
    m.title             AS movie_title,
    m.certification,
    sh.language,
    sh.format,
    sh.audio_spec,
    sh.video_spec,
    sh.show_time,
    sh.price
FROM       shows    sh
INNER JOIN movies   m   ON sh.movie_id   = m.movie_id
INNER JOIN screens  sc  ON sh.screen_id  = sc.screen_id
INNER JOIN theatres t   ON sc.theatre_id = t.theatre_id
WHERE  t.theatre_id = 1               -- change theatre here
  AND  sh.show_date = '2024-09-25'    -- change date here
ORDER BY
    m.title    ASC,
    sh.show_time ASC;
