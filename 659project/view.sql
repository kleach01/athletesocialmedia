-- View with relavant data


DROP VIEW IF EXISTS vw_athletes_social;
CREATE VIEW vw_athletes_social AS
WITH athlete_socials AS (
    -- Get distinct athletes who have at least one social account
    SELECT DISTINCT a.athlete_id 
    FROM athletes a
    JOIN social_accounts sa ON a.athlete_id = sa.athlete_id
    WHERE sa.handle IS NOT NULL
)
SELECT DISTINCT
    a.athlete_name,
    a.athlete_gender as gender,
    a.athlete_year as year,
    u.university_name,
    s.sport_name,
    'https://' + u.university_url as university_url,
    u.university_location as location,
    u.university_conference as conference,
    sa.handle,
    'https://' + sp.platform_url + '/' + sa.handle as social_url,
    sp.platform_name as platform,
    sa.follower_count,
    sa.engagement_rate
FROM athletes a
JOIN athlete_socials ast ON a.athlete_id = ast.athlete_id
JOIN universities u ON a.university_id = u.university_id
JOIN sports s ON a.sport_id = s.sport_id
JOIN social_accounts sa ON a.athlete_id = sa.athlete_id
JOIN social_platforms sp ON sa.platform_id = sp.platform_id
WHERE sa.handle IS NOT NULL;