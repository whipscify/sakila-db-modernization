-- #1: Daily Active Users
SELECT
    DATE(s.start_ts) AS activity_date,
    COUNT(DISTINCT up.account_id) AS daily_active_users
FROM streaming_sessions s
JOIN user_profiles up
    ON s.profile_id = up.profile_id
GROUP BY DATE(s.start_ts)
ORDER BY activity_date;

-- #2: Average Watch Time per Content
SELECT
    c.title,
    ROUND(
        AVG(EXTRACT(EPOCH FROM (s.end_ts - s.start_ts)) / 60),
        2
    ) AS avg_watch_time_minutes
FROM streaming_sessions s
JOIN content c
    ON s.content_id = c.content_id
WHERE s.end_ts IS NOT NULL
GROUP BY c.content_id, c.title
ORDER BY avg_watch_time_minutes DESC;

-- #3: Top Content
SELECT
    c.title,
    COUNT(s.session_id) AS total_sessions,
    COUNT(DISTINCT s.profile_id) AS unique_profiles
FROM streaming_sessions s
JOIN content c
    ON s.content_id = c.content_id
GROUP BY c.content_id, c.title
ORDER BY total_sessions DESC;

-- #4: Content Availability per Region
SELECT
    r.region_name,
    COUNT(DISTINCT l.content_id) AS available_content
FROM licenses l
JOIN regions r
    ON l.region_id = r.region_id
WHERE l.license_status = 'ACTIVE'
GROUP BY r.region_id, r.region_name
ORDER BY available_content DESC;

-- #5: Returning Users/Retention Indicator
SELECT
    up.account_id,
    COUNT(DISTINCT DATE(s.start_ts)) AS active_days
FROM streaming_sessions s
JOIN user_profiles up
    ON s.profile_id = up.profile_id
GROUP BY up.account_id
HAVING COUNT(DISTINCT DATE(s.start_ts)) > 1
ORDER BY active_days DESC;

-- #6: Churn Indicator
SELECT
    a.account_id,
    a.email,
    p.plan_name,
    s.status,
    s.start_date,
    s.end_date
FROM subscriptions s
JOIN accounts a
    ON s.account_id = a.account_id
JOIN plans p
    ON s.plan_id = p.plan_id
WHERE s.status IN ('CANCELLED', 'EXPIRED')
ORDER BY s.end_date;