-- #1: ACCOUNTS
CREATE TABLE accounts (
    account_id BIGSERIAL PRIMARY KEY,
    email VARCHAR(255) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    account_status VARCHAR(20) NOT NULL
        CHECK (account_status IN ('ACTIVE', 'SUSPENDED', 'DELETED')),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    deleted_at TIMESTAMP
);


-- #2: USER PROFILES
CREATE TABLE user_profiles (
    profile_id BIGSERIAL PRIMARY KEY,
    account_id BIGINT NOT NULL,
    profile_name VARCHAR(100) NOT NULL,
    is_kids_profile BOOLEAN NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_profiles_account
        FOREIGN KEY (account_id)
        REFERENCES accounts(account_id)
);


-- #3: PLANS
CREATE TABLE plans (
    plan_id SERIAL PRIMARY KEY,
    plan_name VARCHAR(50) NOT NULL UNIQUE,
    monthly_price NUMERIC(10,2) NOT NULL
        CHECK (monthly_price >= 0),
    max_devices INTEGER NOT NULL
        CHECK (max_devices > 0),
    max_quality VARCHAR(20) NOT NULL
        CHECK (max_quality IN ('SD', 'HD', 'FULL_HD', '4K')),
    is_active BOOLEAN NOT NULL
);


-- #4: SUBSCRIPTIONS
CREATE TABLE subscriptions (
    subscription_id BIGSERIAL PRIMARY KEY,
    account_id BIGINT NOT NULL,
    plan_id INTEGER NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(20) NOT NULL
        CHECK (status IN ('ACTIVE', 'PAUSED', 'CANCELLED', 'EXPIRED')),
    payment_method VARCHAR(30) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_subscriptions_account
        FOREIGN KEY (account_id)
        REFERENCES accounts(account_id),

    CONSTRAINT fk_subscriptions_plan
        FOREIGN KEY (plan_id)
        REFERENCES plans(plan_id),

    CONSTRAINT chk_subscription_dates
        CHECK (end_date IS NULL OR end_date >= start_date)
);


-- #5: CONTENT
CREATE TABLE content (
    content_id BIGSERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    release_year INTEGER
        CHECK (release_year BETWEEN 1888 AND 2100),
    content_type VARCHAR(20) NOT NULL
        CHECK (content_type IN ('MOVIE', 'SERIES')),
    language VARCHAR(50),
    duration_minutes INTEGER
        CHECK (duration_minutes > 0),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);


-- #6: GENRES
CREATE TABLE genres (
    genre_id SERIAL PRIMARY KEY,
    genre_name VARCHAR(50) NOT NULL UNIQUE
);


-- #7: CONTENT GENRES
CREATE TABLE content_genres (
    content_id BIGINT NOT NULL,
    genre_id INTEGER NOT NULL,

    PRIMARY KEY (content_id, genre_id),

    CONSTRAINT fk_content_genres_content
        FOREIGN KEY (content_id)
        REFERENCES content(content_id),

    CONSTRAINT fk_content_genres_genre
        FOREIGN KEY (genre_id)
        REFERENCES genres(genre_id)
);


-- #8: SERIES
CREATE TABLE series (
    series_id BIGINT PRIMARY KEY,
    total_seasons INTEGER NOT NULL
        CHECK (total_seasons > 0),
    status VARCHAR(20) NOT NULL
        CHECK (status IN ('ONGOING', 'COMPLETED', 'CANCELLED')),

    CONSTRAINT fk_series_content
        FOREIGN KEY (series_id)
        REFERENCES content(content_id)
);


-- #9: EPISODES
CREATE TABLE episodes (
    episode_id BIGSERIAL PRIMARY KEY,
    series_id BIGINT NOT NULL,
    season_number INTEGER NOT NULL
        CHECK (season_number > 0),
    episode_number INTEGER NOT NULL
        CHECK (episode_number > 0),
    title VARCHAR(255) NOT NULL,
    duration_minutes INTEGER
        CHECK (duration_minutes > 0),
    release_date DATE,

    CONSTRAINT fk_episodes_series
        FOREIGN KEY (series_id)
        REFERENCES series(series_id),

    CONSTRAINT uq_episode_number
        UNIQUE (series_id, season_number, episode_number)
);


-- #10: REGIONS
CREATE TABLE regions (
    region_id SERIAL PRIMARY KEY,
    region_code VARCHAR(10) NOT NULL UNIQUE,
    region_name VARCHAR(100) NOT NULL UNIQUE
);


-- #11: CONTENT PROVIDERS
CREATE TABLE content_providers (
    provider_id BIGSERIAL PRIMARY KEY,
    provider_name VARCHAR(150) NOT NULL UNIQUE,
    contact_email VARCHAR(255)
);


-- #12: LICENSES
CREATE TABLE licenses (
    license_id BIGSERIAL PRIMARY KEY,
    content_id BIGINT NOT NULL,
    provider_id BIGINT NOT NULL,
    region_id INTEGER NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    license_status VARCHAR(20) NOT NULL
        CHECK (license_status IN ('ACTIVE', 'EXPIRED', 'PENDING')),
    drm_system VARCHAR(50),
    encryption_type VARCHAR(50),

    CONSTRAINT fk_licenses_content
        FOREIGN KEY (content_id)
        REFERENCES content(content_id),

    CONSTRAINT fk_licenses_provider
        FOREIGN KEY (provider_id)
        REFERENCES content_providers(provider_id),

    CONSTRAINT fk_licenses_region
        FOREIGN KEY (region_id)
        REFERENCES regions(region_id),

    CONSTRAINT chk_license_dates
        CHECK (end_date IS NULL OR end_date >= start_date)
);


-- #13: DEVICES
CREATE TABLE devices (
    device_id BIGSERIAL PRIMARY KEY,
    account_id BIGINT NOT NULL,
    device_type VARCHAR(30) NOT NULL,
    device_name VARCHAR(100),
    os VARCHAR(50),
    last_seen_at TIMESTAMP,

    CONSTRAINT fk_devices_account
        FOREIGN KEY (account_id)
        REFERENCES accounts(account_id)
);


-- #14: STREAMING SESSIONS
CREATE TABLE streaming_sessions (
    session_id BIGSERIAL PRIMARY KEY,
    profile_id BIGINT NOT NULL,
    content_id BIGINT NOT NULL,
    device_id BIGINT NOT NULL,
    start_ts TIMESTAMP NOT NULL,
    end_ts TIMESTAMP,
    bitrate_kbps INTEGER
        CHECK (bitrate_kbps > 0),
    completed BOOLEAN NOT NULL DEFAULT FALSE,

    CONSTRAINT fk_sessions_profile
        FOREIGN KEY (profile_id)
        REFERENCES user_profiles(profile_id),

    CONSTRAINT fk_sessions_content
        FOREIGN KEY (content_id)
        REFERENCES content(content_id),

    CONSTRAINT fk_sessions_device
        FOREIGN KEY (device_id)
        REFERENCES devices(device_id),

    CONSTRAINT chk_session_dates
        CHECK (end_ts IS NULL OR end_ts >= start_ts)
);


-- #15: PLAY EVENTS
CREATE TABLE play_events (
    event_id BIGSERIAL PRIMARY KEY,
    session_id BIGINT NOT NULL,
    event_type VARCHAR(20) NOT NULL
        CHECK (event_type IN ('PLAY', 'PAUSE', 'RESUME', 'SEEK', 'STOP')),
    event_ts TIMESTAMP NOT NULL,
    position_seconds INTEGER
        CHECK (position_seconds >= 0),

    CONSTRAINT fk_play_events_session
        FOREIGN KEY (session_id)
        REFERENCES streaming_sessions(session_id)
);


-- #16: WATCH HISTORY
CREATE TABLE watch_history (
    history_id BIGSERIAL PRIMARY KEY,
    profile_id BIGINT NOT NULL,
    content_id BIGINT NOT NULL,
    last_watched_at TIMESTAMP NOT NULL,
    progress_seconds INTEGER
        CHECK (progress_seconds >= 0),
    completed BOOLEAN NOT NULL,

    CONSTRAINT fk_watch_history_profile
        FOREIGN KEY (profile_id)
        REFERENCES user_profiles(profile_id),

    CONSTRAINT fk_watch_history_content
        FOREIGN KEY (content_id)
        REFERENCES content(content_id)
);


-- #17: PLAYLISTS
CREATE TABLE playlists (
    playlist_id BIGSERIAL PRIMARY KEY,
    profile_id BIGINT NOT NULL,
    playlist_name VARCHAR(100) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_playlists_profile
        FOREIGN KEY (profile_id)
        REFERENCES user_profiles(profile_id)
);


-- #18: PLAYLIST ITEMS
CREATE TABLE playlist_items (
    playlist_id BIGINT NOT NULL,
    content_id BIGINT NOT NULL,
    position INTEGER NOT NULL
        CHECK (position > 0),

    PRIMARY KEY (playlist_id, content_id),

    CONSTRAINT fk_playlist_items_playlist
        FOREIGN KEY (playlist_id)
        REFERENCES playlists(playlist_id),

    CONSTRAINT fk_playlist_items_content
        FOREIGN KEY (content_id)
        REFERENCES content(content_id),

    CONSTRAINT uq_playlist_position
        UNIQUE (playlist_id, position)
);


-- INDEXES FOR ANALYTIC WORKLOADS
CREATE INDEX idx_subscriptions_account
    ON subscriptions(account_id);

CREATE INDEX idx_devices_account
    ON devices(account_id);

CREATE INDEX idx_sessions_profile
    ON streaming_sessions(profile_id);

CREATE INDEX idx_sessions_content
    ON streaming_sessions(content_id);

CREATE INDEX idx_sessions_device
    ON streaming_sessions(device_id);

CREATE INDEX idx_sessions_start_ts
    ON streaming_sessions(start_ts);

CREATE INDEX idx_play_events_session_time
    ON play_events(session_id, event_ts);

CREATE INDEX idx_watch_history_profile
    ON watch_history(profile_id);

CREATE INDEX idx_watch_history_content
    ON watch_history(content_id);

CREATE INDEX idx_licenses_content_region
    ON licenses(content_id, region_id);

CREATE INDEX idx_licenses_region_dates
    ON licenses(region_id, start_date, end_date);