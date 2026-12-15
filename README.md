<<<<<<< HEAD
# Meta Ads Analytics Dashboard

A Power BI analytics project evaluating Meta Ads (Facebook & Instagram) campaign performance, audience demographics, engagement funnels, and budget efficiency.

## Project Structure

```text
Meta-Ads-Analytics-Dashboard/
├── dataset/
│   ├── ad_events.csv       # 200,000-row representative sample of ad interaction events (Impressions, Clicks, Shares, Comments, Purchases)
│   ├── ads.csv             # 200 ad creatives with platform, ad type, and targeting attributes
│   ├── campaigns.csv       # 50 campaigns with dates, duration, and total budget
│   └── users.csv           # 9,841 users with demographics, location, and interests
├── dashboard/
│   └── Meta_Ad_Performance_Dashboard.pbix
├── screenshots/
│   └── (Add exported dashboard PNGs here, e.g. overview.png, campaign_analysis.png)
├── SQL/
│   └── analysis_queries.sql
└── README.md
```

## Data Model & Relationships

The Power BI semantic model connects four normalized tables in a star/snowflake layout:

- `ad_events[ad_id]` → `ads[ad_id]` (Many-to-One)
- `ads[campaign_id]` → `campaigns[campaign_id]` (Many-to-One)
- `ad_events[user_id]` → `users[user_id]` (Many-to-One)
- `Calendar Table` generated via DAX `CALENDAR(MIN(ad_events[Event Date]), MAX(ad_events[Event Date]))`

## Key DAX Metrics

| Metric | Definition |
|---|---|
| **Impressions** | Count of `Impression` events |
| **Clicks** | Count of `Click` events |
| **Shares** | Count of `Share` events |
| **Comments** | Count of `Comment` events |
| **Purchases** | Count of `Purchase` events |
| **Engagements** | `Clicks + Shares + Comments` |
| **CTR (Click Through Rate)** | `Clicks / Impressions` |
| **Engagement Rate** | `Engagements / Impressions` |
| **Conversion Rate** | `Purchases / Clicks` |
| **Purchase Rate** | `Purchases / Impressions` |
| **Total Budget** | `SUM(campaigns[total_budget])` |
| **Avg Budget Per Campaign** | `AVERAGE(campaigns[total_budget])` |

## Report Pages

1. **Facebook** (`1570 × 940`) — Dynamic metric selector across Gender, Age, Country, Ad Type, Monthly, Weekly, and Hourly views.
2. **Instagram** (`1570 × 940`) — Parallel performance breakdown for Instagram placements.
3. **Calendar Tooltip** (`338 × 430`) — Interactive tooltip page for date-level hover insights.

## How to Use

1. Open `dashboard/Meta_Ad_Performance_Dashboard.pbix` in **Power BI Desktop**.
2. To refresh data from the local CSVs, update the Power Query file paths to point to the `dataset/` folder.
3. Run `SQL/analysis_queries.sql` against any SQL database loaded with the four `dataset/*.csv` tables to reproduce the core KPIs and breakdowns.
4. Export screenshots of the **Facebook** and **Instagram** report pages into `screenshots/` if publishing to GitHub.
=======
# meta-ads-performance-dashboard
>>>>>>> e6c1a2072fb2690f235788d62cf6925ff79530cf
