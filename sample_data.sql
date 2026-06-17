USE bookmyshow_case;

INSERT INTO theatre
(theatre_name, city, address)
VALUES
('PVR Nexus','Bangalore','Koramangala');

INSERT INTO movie
(movie_name,language,format,certificate,duration_minutes)
VALUES
('Dasara','Telugu','2D','UA',156),
('Kisi Ka Bhai Kisi Ki Jaan','Hindi','2D','UA',145),
('Tu Jhoothi Main Makkaar','Hindi','2D','UA',160),
('Avatar: The Way of Water','English','3D','UA',192);

INSERT INTO screen
(theatre_id,screen_name,capacity)
VALUES
(1,'Screen 1',250),
(1,'Screen 2',180);

INSERT INTO show_schedule
(movie_id,screen_id,show_date,start_time,end_time)
VALUES
(1,1,'2023-04-25','12:15:00','14:51:00'),
(2,1,'2023-04-25','13:00:00','15:25:00'),
(2,1,'2023-04-25','16:10:00','18:35:00'),
(2,1,'2023-04-25','18:20:00','20:45:00'),
(2,1,'2023-04-25','19:20:00','21:45:00'),
(2,1,'2023-04-25','22:30:00','00:55:00'),
(3,2,'2023-04-25','13:15:00','15:55:00'),
(4,2,'2023-04-25','13:20:00','16:32:00');