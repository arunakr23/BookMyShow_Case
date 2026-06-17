USE bookmyshow_case;

SELECT
    m.movie_name,
    m.language,
    m.format,
    TIME_FORMAT(s.start_time,'%h:%i %p') AS show_time
FROM show_schedule s
JOIN movie m
    ON s.movie_id = m.movie_id
JOIN screen sc
    ON s.screen_id = sc.screen_id
JOIN theatre t
    ON sc.theatre_id = t.theatre_id
WHERE t.theatre_id = 1
  AND s.show_date = '2023-04-25'
ORDER BY m.movie_name,s.start_time;