-- #1: ACCOUNTS
INSERT INTO accounts
(email, password_hash, account_status, created_at, deleted_at)
VALUES
('nida@example.com', 'hash_nida', 'ACTIVE', '2026-08-01 09:00:00', NULL),
('pinus@example.com', 'hash_pinus', 'ACTIVE', '2026-08-03 10:00:00', NULL),
('azmud@example.com', 'hash_azmud', 'ACTIVE', '2026-08-05 11:00:00', NULL),
('kayyis@example.com', 'hash_kayyis', 'ACTIVE', '2026-08-07 12:00:00', NULL),
('lida@example.com', 'hash_lida', 'ACTIVE', '2026-08-10 13:00:00', NULL),
('yayak@example.com', 'hash_yayak', 'SUSPENDED', '2026-08-12 14:00:00', NULL),
('nares@example.com', 'hash_nares', 'ACTIVE', '2026-08-15 15:00:00', NULL);


-- #2: USER PROFILES
INSERT INTO user_profiles
(account_id, profile_name, is_kids_profile, created_at)
VALUES
(1, 'Nida', FALSE, '2026-08-01 09:05:00'),
(2, 'Pinus', FALSE, '2026-08-03 10:05:00'),
(3, 'Azmud', FALSE, '2026-08-05 11:05:00'),
(4, 'Kayyis', FALSE, '2026-08-07 12:05:00'),
(5, 'Lida', FALSE, '2026-08-10 13:05:00'),
(6, 'Yayak', FALSE, '2026-08-12 14:05:00'),
(7, 'Nares', FALSE, '2026-08-15 15:05:00');


-- #3: PLANS
INSERT INTO plans
(plan_name, monthly_price, max_devices, max_quality, is_active)
VALUES
('Basic', 49000, 1, 'HD', TRUE),
('Standard', 89000, 2, 'FULL_HD', TRUE),
('Premium', 139000, 4, '4K', TRUE);


-- #4: SUBSCRIPTIONS
INSERT INTO subscriptions
(account_id, plan_id, start_date, end_date, status, payment_method, created_at)
VALUES
(1, 3, '2026-08-01', NULL, 'ACTIVE', 'Credit Card', '2026-08-01 09:10:00'),
(2, 2, '2026-08-03', NULL, 'ACTIVE', 'E-Wallet', '2026-08-03 10:10:00'),
(3, 1, '2026-08-05', NULL, 'ACTIVE', 'Bank Transfer', '2026-08-05 11:10:00'),
(4, 2, '2026-08-07', '2026-09-20', 'CANCELLED', 'E-Wallet', '2026-08-07 12:10:00'),
(5, 3, '2026-08-10', '2026-09-15', 'EXPIRED', 'Credit Card', '2026-08-10 13:10:00'),
(6, 1, '2026-08-12', NULL, 'PAUSED', 'E-Wallet', '2026-08-12 14:10:00'),
(7, 2, '2026-08-15', NULL, 'ACTIVE', 'Credit Card', '2026-08-15 15:10:00');


-- #5: DEVICES
INSERT INTO devices
(account_id, device_type, device_name, os, last_seen_at)
VALUES
(1, 'Laptop', 'Nida Laptop', 'Windows 11', '2026-09-29 21:30:00'),
(1, 'Phone', 'Nida Phone', 'Android', '2026-09-29 19:00:00'),
(2, 'Laptop', 'Pinus Laptop', 'Windows 11', '2026-09-28 20:15:00'),
(3, 'Phone', 'Azmud Phone', 'Android', '2026-09-29 18:20:00'),
(4, 'Tablet', 'Kayyis Tablet', 'iPadOS', '2026-09-19 20:00:00'),
(5, 'Laptop', 'Lida Laptop', 'macOS', '2026-09-14 22:00:00'),
(6, 'Phone', 'Yayak Phone', 'Android', '2026-09-18 19:30:00'),
(7, 'Smart TV', 'Nares TV', 'Tizen', '2026-09-29 22:00:00');


-- #6: CONTENT
INSERT INTO content
(title, description, release_year, content_type, language, duration_minutes, created_at)
VALUES
('Inception', 'A thief enters dreams to perform corporate espionage.', 2010, 'MOVIE', 'English', 148, '2026-08-01 08:00:00'),
('The Social Network', 'The story of the creation of a major social network.', 2010, 'MOVIE', 'English', 120, '2026-08-01 08:10:00'),
('Parasite', 'A poor family becomes involved with a wealthy household.', 2019, 'MOVIE', 'Korean', 132, '2026-08-01 08:20:00'),
('Our Planet', 'A documentary series exploring the natural world.', 2019, 'SERIES', 'English', 50, '2026-08-01 08:30:00'),
('The Conjuring', 'A family encounters supernatural events.', 2013, 'MOVIE', 'English', 112, '2026-08-01 08:40:00'),
('The Intern', 'A senior intern joins a growing fashion company.', 2015, 'MOVIE', 'English', 121, '2026-08-01 08:50:00'),
('Train to Busan', 'Passengers fight to survive a zombie outbreak.', 2016, 'MOVIE', 'Korean', 118, '2026-08-01 09:00:00'),
('Interstellar', 'Explorers travel through space in search of a new home.', 2014, 'MOVIE', 'English', 169, '2026-08-01 09:10:00'),
('20th Century Girl', 'A young woman remembers her first love.', 2022, 'MOVIE', 'Korean', 119, '2026-08-01 09:20:00'),
('Decision to Leave', 'A detective investigates a mysterious death.', 2022, 'MOVIE', 'Korean', 138, '2026-08-01 09:30:00'),
('Extreme Job', 'Police officers operate a fried chicken restaurant undercover.', 2019, 'MOVIE', 'Korean', 111, '2026-08-01 09:40:00'),
('Forgotten', 'A man investigates the disappearance of his brother.', 2017, 'MOVIE', 'Korean', 109, '2026-08-01 09:50:00');


-- #7: GENRES
INSERT INTO genres
(genre_name)
VALUES
('Science Fiction'),
('Romance'),
('Comedy'),
('Documentary'),
('Action'),
('Fantasy'),
('Drama'),
('Horror'),
('Thriller'),
('Mystery');


-- #8: CONTENT GENRES
INSERT INTO content_genres
(content_id, genre_id)
VALUES
(1,1),(1,9),
(2,7),
(3,7),(3,9),
(4,4),
(5,8),
(6,3),(6,7),
(7,5),(7,8),
(8,1),(8,7),
(9,2),(9,7),
(10,2),(10,9),
(11,5),(11,3),
(12,9),(12,10);


-- #9: SERIES
INSERT INTO series
(series_id, total_seasons, status)
VALUES
(4, 1, 'COMPLETED');


-- #10: EPISODES
INSERT INTO episodes
(series_id, season_number, episode_number, title, duration_minutes, release_date)
VALUES
(4, 1, 1, 'One Planet', 50, '2019-11-05'),
(4, 1, 2, 'Frozen Worlds', 50, '2019-11-12'),
(4, 1, 3, 'Jungles', 50, '2019-11-19');


-- #11: REGIONS
INSERT INTO regions
(region_code, region_name)
VALUES
('ID', 'Indonesia'),
('SG', 'Singapore'),
('MY', 'Malaysia'),
('US', 'United States');


-- #12: CONTENT PROVIDERS
INSERT INTO content_providers
(provider_name, contact_email)
VALUES
('Global Studios', 'contact@globalstudios.com'),
('Asia Media', 'contact@asiamedia.com'),
('IndoStream', 'contact@indostream.com');


-- #13: LICENSES
INSERT INTO licenses
(content_id, provider_id, region_id, start_date, end_date, license_status, drm_system, encryption_type)
VALUES
(1, 1, 1, '2026-01-01', NULL, 'ACTIVE', 'Widevine', 'AES-128'),
(1, 1, 2, '2026-01-01', NULL, 'ACTIVE', 'Widevine', 'AES-128'),

(2, 1, 1, '2026-02-01', NULL, 'ACTIVE', 'PlayReady', 'AES-256'),

(3, 2, 1, '2026-01-01', NULL, 'ACTIVE', 'Widevine', 'AES-128'),
(3, 2, 3, '2026-01-01', NULL, 'ACTIVE', 'Widevine', 'AES-128'),

(4, 1, 1, '2026-01-01', NULL, 'ACTIVE', 'Widevine', 'AES-128'),
(4, 1, 2, '2026-01-01', NULL, 'ACTIVE', 'Widevine', 'AES-128'),
(4, 1, 4, '2026-01-01', '2026-09-01', 'EXPIRED', 'Widevine', 'AES-128'),

(5, 2, 1, '2026-03-01', NULL, 'ACTIVE', 'PlayReady', 'AES-256'),

(7, 2, 1, '2026-01-01', NULL, 'ACTIVE', 'Widevine', 'AES-128'),

(8, 1, 4, '2026-01-01', NULL, 'ACTIVE', 'PlayReady', 'AES-256'),

(10, 3, 1, '2026-04-01', NULL, 'ACTIVE', 'Widevine', 'AES-128');


-- #14: STREAMING SESSIONS
INSERT INTO streaming_sessions
(profile_id, content_id, device_id, start_ts, end_ts, bitrate_kbps, completed)
VALUES
-- 2026-09-20
(1, 1, 1, '2026-09-20 19:00:00', '2026-09-20 21:10:00', 8500, TRUE),
(2, 3, 3, '2026-09-20 20:00:00', '2026-09-20 21:30:00', 5200, TRUE),

-- 2026-09-21
(1, 8, 2, '2026-09-21 19:30:00', '2026-09-21 22:00:00', 9800, TRUE),
(3, 1, 4, '2026-09-21 20:00:00', '2026-09-21 21:00:00', 4500, FALSE),
(4, 7, 5, '2026-09-21 21:00:00', '2026-09-21 22:45:00', 6200, TRUE),

-- 2026-09-22
(1, 3, 1, '2026-09-22 18:30:00', '2026-09-22 20:35:00', 7600, TRUE),
(2, 1, 3, '2026-09-22 19:00:00', '2026-09-22 21:20:00', 8100, TRUE),

-- 2026-09-23
(2, 1, 3, '2026-09-23 20:00:00', '2026-09-23 22:00:00', 7800, TRUE),
(5, 9, 6, '2026-09-23 19:30:00', '2026-09-23 21:00:00', 4100, TRUE),
(7, 8, 8, '2026-09-23 20:30:00', '2026-09-23 23:00:00', 10200, TRUE),

-- 2026-09-24
(1, 1, 2, '2026-09-24 18:00:00', '2026-09-24 20:25:00', 9000, TRUE),
(3, 7, 4, '2026-09-24 20:00:00', '2026-09-24 21:50:00', 5500, TRUE),
(4, 6, 5, '2026-09-24 19:00:00', '2026-09-24 20:10:00', 4800, TRUE),

-- 2026-09-25
(1, 8, 1, '2026-09-25 19:00:00', '2026-09-25 21:50:00', 9500, TRUE),
(2, 3, 3, '2026-09-25 20:00:00', '2026-09-25 21:40:00', 5100, TRUE),
(6, 5, 7, '2026-09-25 21:00:00', '2026-09-25 22:00:00', 3000, FALSE),

-- 2026-09-26
(3, 1, 4, '2026-09-26 18:30:00', '2026-09-26 20:45:00', 6900, TRUE),
(5, 10, 6, '2026-09-26 20:00:00', '2026-09-26 22:00:00', 4700, TRUE),
(7, 7, 8, '2026-09-26 19:00:00', '2026-09-26 20:40:00', 6300, TRUE),

-- 2026-09-27
(1, 3, 1, '2026-09-27 18:00:00', '2026-09-27 20:30:00', 8200, TRUE),
(2, 8, 3, '2026-09-27 20:00:00', '2026-09-27 22:30:00', 8800, TRUE),
(3, 1, 4, '2026-09-27 21:00:00', '2026-09-27 22:15:00', 4900, FALSE),

-- 2026-09-28
(1, 1, 2, '2026-09-28 18:00:00', '2026-09-28 20:00:00', 9100, TRUE),
(4, 7, 5, '2026-09-28 20:00:00', '2026-09-28 21:30:00', 5800, TRUE),
(7, 8, 8, '2026-09-28 21:00:00', '2026-09-28 23:20:00', 10000, TRUE),

-- 2026-09-29
(1, 8, 1, '2026-09-29 19:00:00', '2026-09-29 21:45:00', 9700, TRUE),
(2, 1, 3, '2026-09-29 20:00:00', '2026-09-29 22:10:00', 8000, TRUE),
(3, 3, 4, '2026-09-29 19:30:00', '2026-09-29 21:00:00', 5300, TRUE),
(7, 7, 8, '2026-09-29 21:00:00', '2026-09-29 22:20:00', 6500, TRUE);


-- #15: PLAY EVENTS
INSERT INTO play_events
(session_id, event_type, event_ts, position_seconds)
VALUES
(1, 'PLAY', '2026-09-20 19:00:00', 0),
(1, 'PAUSE', '2026-09-20 20:00:00', 3600),
(1, 'RESUME', '2026-09-20 20:02:00', 3600),
(1, 'STOP', '2026-09-20 21:10:00', 7800),

(2, 'PLAY', '2026-09-20 20:00:00', 0),
(2, 'SEEK', '2026-09-20 20:45:00', 2700),
(2, 'STOP', '2026-09-20 21:30:00', 5400),

(3, 'PLAY', '2026-09-21 19:30:00', 0),
(3, 'PAUSE', '2026-09-21 20:30:00', 3600),
(3, 'RESUME', '2026-09-21 20:32:00', 3600),
(3, 'STOP', '2026-09-21 22:00:00', 9000),

(7, 'PLAY', '2026-09-22 19:00:00', 0),
(7, 'SEEK', '2026-09-22 20:00:00', 3600),
(7, 'STOP', '2026-09-22 21:20:00', 8400),

(10, 'PLAY', '2026-09-23 20:30:00', 0),
(10, 'PAUSE', '2026-09-23 21:30:00', 3600),
(10, 'STOP', '2026-09-23 23:00:00', 9000);


-- #16: WATCH HISTORY
INSERT INTO watch_history
(profile_id, content_id, last_watched_at, progress_seconds, completed)
VALUES
(1, 1, '2026-09-28 20:00:00', 7200, TRUE),
(1, 8, '2026-09-29 21:45:00', 9900, TRUE),
(2, 1, '2026-09-29 22:10:00', 7800, TRUE),
(2, 3, '2026-09-25 21:40:00', 6000, TRUE),
(3, 1, '2026-09-27 22:15:00', 4500, FALSE),
(3, 3, '2026-09-29 21:00:00', 5400, TRUE),
(3, 7, '2026-09-24 21:50:00', 6600, TRUE),
(4, 7, '2026-09-28 21:30:00', 5400, TRUE),
(4, 6, '2026-09-24 20:10:00', 4200, TRUE),
(5, 9, '2026-09-23 21:00:00', 5400, TRUE),
(5, 10, '2026-09-26 22:00:00', 7200, TRUE),
(6, 5, '2026-09-25 22:00:00', 3600, FALSE),
(7, 8, '2026-09-29 22:20:00', 8400, TRUE),
(7, 7, '2026-09-29 22:20:00', 4800, TRUE);


-- #17: PLAYLIST
INSERT INTO playlists
(profile_id, playlist_name, created_at)
VALUES
(1, 'My Favorites', '2026-08-10 10:00:00'),
(2, 'Weekend Movies', '2026-08-12 11:00:00'),
(3, 'Korean Movies', '2026-08-15 12:00:00'),
(4, 'Action Night', '2026-08-18 13:00:00'),
(5, 'Romance Collection', '2026-08-20 14:00:00'),
(6, 'Horror Night', '2026-08-22 15:00:00'),
(7, 'Sci-Fi Picks', '2026-08-25 16:00:00');


-- #18: PLAYLIST ITEMS
INSERT INTO playlist_items
(playlist_id, content_id, position)
VALUES
(1, 1, 1),
(1, 8, 2),
(1, 3, 3),

(2, 6, 1),
(2, 11, 2),
(2, 2, 3),

(3, 3, 1),
(3, 7, 2),
(3, 9, 3),
(3, 10, 4),

(4, 7, 1),
(4, 11, 2),

(5, 9, 1),
(5, 10, 2),

(6, 5, 1),
(6, 12, 2),

(7, 1, 1),
(7, 8, 2);