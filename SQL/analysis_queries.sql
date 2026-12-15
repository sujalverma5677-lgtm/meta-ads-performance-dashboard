-- ============================================================================
-- Meta Ads Performance Analytics - SQL Analysis Queries
-- ============================================================================
-- Tables:
--   ad_events (event_id, ad_id, user_id, timestamp, day_of_week, time_of_day, event_type)
--   ads       (ad_id, campaign_id, ad_platform, ad_type, target_gender, target_age_group, target_interests)
--   campaigns (campaign_id, name, start_date, end_date, duration_days, total_budget)
--   users     (user_id, user_gender, user_age, age_group, country, location, interests)
-- ============================================================================


-- 1. Overall KPI Summary
SELECT
    COUNT(CASE WHEN event_type = 'Impression' THEN 1 END) AS impressions,
    COUNT(CASE WHEN event_type = 'Click' THEN 1 END) AS clicks,
    COUNT(CASE WHEN event_type = 'Share' THEN 1 END) AS shares,
    COUNT(CASE WHEN event_type = 'Comment' THEN 1 END) AS comments,
    COUNT(CASE WHEN event_type = 'Purchase' THEN 1 END) AS purchases,
    (
        COUNT(CASE WHEN event_type = 'Click' THEN 1 END)
        + COUNT(CASE WHEN event_type = 'Share' THEN 1 END)
        + COUNT(CASE WHEN event_type = 'Comment' THEN 1 END)
    ) AS engagements,
    ROUND(
        COUNT(CASE WHEN event_type = 'Click' THEN 1 END) * 100.0
        / NULLIF(COUNT(CASE WHEN event_type = 'Impression' THEN 1 END), 0),
        2
    ) AS ctr_pct,
    ROUND(
        (
            COUNT(CASE WHEN event_type = 'Click' THEN 1 END)
            + COUNT(CASE WHEN event_type = 'Share' THEN 1 END)
            + COUNT(CASE WHEN event_type = 'Comment' THEN 1 END)
        ) * 100.0
        / NULLIF(COUNT(CASE WHEN event_type = 'Impression' THEN 1 END), 0),
        2
    ) AS engagement_rate_pct,
    ROUND(
        COUNT(CASE WHEN event_type = 'Purchase' THEN 1 END) * 100.0
        / NULLIF(COUNT(CASE WHEN event_type = 'Click' THEN 1 END), 0),
        2
    ) AS conversion_rate_pct,
    ROUND(
        COUNT(CASE WHEN event_type = 'Purchase' THEN 1 END) * 100.0
        / NULLIF(COUNT(CASE WHEN event_type = 'Impression' THEN 1 END), 0),
        2
    ) AS purchase_rate_pct
FROM ad_events;


-- 2. Campaign Budget Summary
SELECT
    COUNT(*) AS total_campaigns,
    ROUND(SUM(total_budget), 2) AS total_budget,
    ROUND(AVG(total_budget), 2) AS avg_budget_per_campaign
FROM campaigns;


-- 3. Performance by Platform (Facebook vs Instagram)
SELECT
    a.ad_platform,
    COUNT(CASE WHEN e.event_type = 'Impression' THEN 1 END) AS impressions,
    COUNT(CASE WHEN e.event_type = 'Click' THEN 1 END) AS clicks,
    COUNT(CASE WHEN e.event_type = 'Share' THEN 1 END) AS shares,
    COUNT(CASE WHEN e.event_type = 'Comment' THEN 1 END) AS comments,
    COUNT(CASE WHEN e.event_type = 'Purchase' THEN 1 END) AS purchases,
    ROUND(
        COUNT(CASE WHEN e.event_type = 'Click' THEN 1 END) * 100.0
        / NULLIF(COUNT(CASE WHEN e.event_type = 'Impression' THEN 1 END), 0),
        2
    ) AS ctr_pct,
    ROUND(
        COUNT(CASE WHEN e.event_type = 'Purchase' THEN 1 END) * 100.0
        / NULLIF(COUNT(CASE WHEN e.event_type = 'Click' THEN 1 END), 0),
        2
    ) AS conversion_rate_pct
FROM ad_events e
JOIN ads a ON e.ad_id = a.ad_id
GROUP BY a.ad_platform
ORDER BY impressions DESC;


-- 4. Campaign Performance & Budget Analysis
SELECT
    c.campaign_id,
    c.name AS campaign_name,
    c.start_date,
    c.end_date,
    c.duration_days,
    c.total_budget,
    COUNT(CASE WHEN e.event_type = 'Impression' THEN 1 END) AS impressions,
    COUNT(CASE WHEN e.event_type = 'Click' THEN 1 END) AS clicks,
    COUNT(CASE WHEN e.event_type = 'Purchase' THEN 1 END) AS purchases,
    ROUND(
        COUNT(CASE WHEN e.event_type = 'Click' THEN 1 END) * 100.0
        / NULLIF(COUNT(CASE WHEN e.event_type = 'Impression' THEN 1 END), 0),
        2
    ) AS ctr_pct,
    ROUND(
        COUNT(CASE WHEN e.event_type = 'Purchase' THEN 1 END) * 100.0
        / NULLIF(COUNT(CASE WHEN e.event_type = 'Click' THEN 1 END), 0),
        2
    ) AS conversion_rate_pct
FROM campaigns c
LEFT JOIN ads a ON c.campaign_id = a.campaign_id
LEFT JOIN ad_events e ON a.ad_id = e.ad_id
GROUP BY c.campaign_id, c.name, c.start_date, c.end_date, c.duration_days, c.total_budget
ORDER BY purchases DESC, impressions DESC;


-- 5. Analysis by Ad Type
SELECT
    a.ad_platform,
    a.ad_type,
    COUNT(CASE WHEN e.event_type = 'Impression' THEN 1 END) AS impressions,
    COUNT(CASE WHEN e.event_type = 'Click' THEN 1 END) AS clicks,
    COUNT(CASE WHEN e.event_type = 'Share' THEN 1 END) AS shares,
    COUNT(CASE WHEN e.event_type = 'Comment' THEN 1 END) AS comments,
    COUNT(CASE WHEN e.event_type = 'Purchase' THEN 1 END) AS purchases,
    ROUND(
        COUNT(CASE WHEN e.event_type = 'Click' THEN 1 END) * 100.0
        / NULLIF(COUNT(CASE WHEN e.event_type = 'Impression' THEN 1 END), 0),
        2
    ) AS ctr_pct
FROM ad_events e
JOIN ads a ON e.ad_id = a.ad_id
GROUP BY a.ad_platform, a.ad_type
ORDER BY a.ad_platform, impressions DESC;


-- 6. Audience Demographics: Performance by Gender
SELECT
    u.user_gender,
    COUNT(CASE WHEN e.event_type = 'Impression' THEN 1 END) AS impressions,
    COUNT(CASE WHEN e.event_type = 'Click' THEN 1 END) AS clicks,
    COUNT(CASE WHEN e.event_type = 'Purchase' THEN 1 END) AS purchases,
    ROUND(
        COUNT(CASE WHEN e.event_type = 'Click' THEN 1 END) * 100.0
        / NULLIF(COUNT(CASE WHEN e.event_type = 'Impression' THEN 1 END), 0),
        2
    ) AS ctr_pct
FROM ad_events e
JOIN users u ON e.user_id = u.user_id
GROUP BY u.user_gender
ORDER BY impressions DESC;


-- 7. Audience Demographics: Performance by Age Group
SELECT
    u.age_group,
    COUNT(CASE WHEN e.event_type = 'Impression' THEN 1 END) AS impressions,
    COUNT(CASE WHEN e.event_type = 'Click' THEN 1 END) AS clicks,
    COUNT(CASE WHEN e.event_type = 'Purchase' THEN 1 END) AS purchases,
    ROUND(
        COUNT(CASE WHEN e.event_type = 'Click' THEN 1 END) * 100.0
        / NULLIF(COUNT(CASE WHEN e.event_type = 'Impression' THEN 1 END), 0),
        2
    ) AS ctr_pct
FROM ad_events e
JOIN users u ON e.user_id = u.user_id
GROUP BY u.age_group
ORDER BY u.age_group;


-- 8. Geographic Performance by Country
SELECT
    u.country,
    COUNT(DISTINCT u.user_id) AS unique_users,
    COUNT(CASE WHEN e.event_type = 'Impression' THEN 1 END) AS impressions,
    COUNT(CASE WHEN e.event_type = 'Click' THEN 1 END) AS clicks,
    COUNT(CASE WHEN e.event_type = 'Purchase' THEN 1 END) AS purchases,
    ROUND(
        COUNT(CASE WHEN e.event_type = 'Purchase' THEN 1 END) * 100.0
        / NULLIF(COUNT(CASE WHEN e.event_type = 'Click' THEN 1 END), 0),
        2
    ) AS conversion_rate_pct
FROM ad_events e
JOIN users u ON e.user_id = u.user_id
GROUP BY u.country
ORDER BY impressions DESC;


-- 9. Monthly Trend
SELECT
    STRFTIME('%Y-%m', timestamp) AS event_month,
    COUNT(CASE WHEN event_type = 'Impression' THEN 1 END) AS impressions,
    COUNT(CASE WHEN event_type = 'Click' THEN 1 END) AS clicks,
    COUNT(CASE WHEN event_type = 'Share' THEN 1 END) AS shares,
    COUNT(CASE WHEN event_type = 'Comment' THEN 1 END) AS comments,
    COUNT(CASE WHEN event_type = 'Purchase' THEN 1 END) AS purchases
FROM ad_events
GROUP BY STRFTIME('%Y-%m', timestamp)
ORDER BY event_month;


-- 10. Weekly Trend (by Day of Week)
SELECT
    day_of_week,
    COUNT(CASE WHEN event_type = 'Impression' THEN 1 END) AS impressions,
    COUNT(CASE WHEN event_type = 'Click' THEN 1 END) AS clicks,
    COUNT(CASE WHEN event_type = 'Purchase' THEN 1 END) AS purchases
FROM ad_events
GROUP BY day_of_week
ORDER BY impressions DESC;


-- 11. Hourly Trend (by Hour of Day)
SELECT
    CAST(STRFTIME('%H', timestamp) AS INTEGER) AS event_hour,
    COUNT(CASE WHEN event_type = 'Impression' THEN 1 END) AS impressions,
    COUNT(CASE WHEN event_type = 'Click' THEN 1 END) AS clicks,
    COUNT(CASE WHEN event_type = 'Purchase' THEN 1 END) AS purchases
FROM ad_events
GROUP BY event_hour
ORDER BY event_hour;
