# BookMyShow Database Design Case Study

## Problem Statement

For a given theatre, display available movies and show timings for the next 7 days.

## Scope

This repository contains:

1. `schema.sql` for table creation
2. `sample_data.sql` for seed rows
3. `queries.sql` for the P2 query

## Entities And Attributes

### 1. theatre
| Attribute | Type | Notes |
|---|---|---|
| theatre_id | INT | Primary key |
| theatre_name | VARCHAR(200) | Theatre name |
| city | VARCHAR(100) | City name |
| address | VARCHAR(255) | Theatre address |

### 2. movie
| Attribute | Type | Notes |
|---|---|---|
| movie_id | INT | Primary key |
| movie_name | VARCHAR(200) | Movie title |
| language | VARCHAR(50) | Movie language |
| format | VARCHAR(20) | 2D / 3D / etc. |
| certificate | VARCHAR(10) | UA / U / A / etc. |
| duration_minutes | INT | Runtime in minutes |

### 3. screen
| Attribute | Type | Notes |
|---|---|---|
| screen_id | INT | Primary key |
| theatre_id | INT | Foreign key to theatre |
| screen_name | VARCHAR(50) | Screen name/number |
| capacity | INT | Seating capacity |

### 4. show_schedule
| Attribute | Type | Notes |
|---|---|---|
| show_id | BIGINT | Primary key |
| movie_id | INT | Foreign key to movie |
| screen_id | INT | Foreign key to screen |
| show_date | DATE | Date of the show |
| start_time | TIME | Start time |
| end_time | TIME | End time |

## Normalization Summary

The design follows 1NF, 2NF, 3NF, and BCNF because each table stores a single entity type, all attributes are atomic, and non-key columns depend only on the key of their own table.

## Table Structures

- `theatre`
- `movie`
- `screen`
- `show_schedule`

## Sample Rows

### theatre
| theatre_id | theatre_name | city | address |
|---|---|---|---|
| 1 | PVR Nexus | Bangalore | Koramangala |

### movie
| movie_id | movie_name | language | format | certificate | duration_minutes |
|---|---|---|---|---|---|
| 1 | Dasara | Telugu | 2D | UA | 156 |
| 2 | Kisi Ka Bhai Kisi Ki Jaan | Hindi | 2D | UA | 145 |
| 3 | Tu Jhoothi Main Makkaar | Hindi | 2D | UA | 160 |
| 4 | Avatar: The Way of Water | English | 3D | UA | 192 |

### screen
| screen_id | theatre_id | screen_name | capacity |
|---|---|---|---|
| 1 | 1 | Screen 1 | 250 |
| 2 | 1 | Screen 2 | 180 |

### show_schedule
| show_id | movie_id | screen_id | show_date | start_time | end_time |
|---|---|---|---|---|---|
| 1 | 1 | 1 | 2023-04-25 | 12:15:00 | 14:51:00 |
| 2 | 2 | 1 | 2023-04-25 | 13:00:00 | 15:25:00 |
| 3 | 2 | 1 | 2023-04-25 | 16:10:00 | 18:35:00 |
| 4 | 2 | 1 | 2023-04-25 | 18:20:00 | 20:45:00 |
| 5 | 2 | 1 | 2023-04-25 | 19:20:00 | 21:45:00 |
| 6 | 2 | 1 | 2023-04-25 | 22:30:00 | 00:55:00 |
| 7 | 3 | 2 | 2023-04-25 | 13:15:00 | 15:55:00 |
| 8 | 4 | 2 | 2023-04-25 | 13:20:00 | 16:32:00 |

## P1 SQL

The full create-table script is in [schema.sql](schema.sql).

The seed data is in [sample_data.sql](sample_data.sql).

## P2 SQL

The query to list all shows for a given theatre and date is in [queries.sql](queries.sql).

Example:

```sql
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
```

## Sample Output

| Movie | Language | Format | Time |
|---|---|---|---|
| Avatar: The Way of Water | English | 3D | 01:20 PM |
| Dasara | Telugu | 2D | 12:15 PM |
| Kisi Ka Bhai Kisi Ki Jaan | Hindi | 2D | 01:00 PM |
| Kisi Ka Bhai Kisi Ki Jaan | Hindi | 2D | 04:10 PM |
| Kisi Ka Bhai Kisi Ki Jaan | Hindi | 2D | 06:20 PM |
| Kisi Ka Bhai Kisi Ki Jaan | Hindi | 2D | 07:20 PM |
| Kisi Ka Bhai Kisi Ki Jaan | Hindi | 2D | 10:30 PM |
| Tu Jhoothi Main Makkaar | Hindi | 2D | 01:15 PM |

## Notes

- The SQL is written for MySQL.
- The design is intentionally normalized to keep theatre, movie, screen, and show timing data separate.