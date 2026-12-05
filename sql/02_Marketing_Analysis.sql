SET search_path TO marketing;

--1. How is the budget distributed and how much attention does each campaign get?

SELECT channel,
       campaign,
       SUM(impressions) AS impressions,
       SUM(clicks)      AS clicks,
       SUM(spend)       AS spend,
       ROUND(SUM(spend) * 100.0 / (SELECT SUM(spend) FROM ad_spend), 2) AS spend_share_pct,
       ROUND(SUM(clicks) * 100.0 / NULLIF(SUM(impressions), 0), 2)      AS ctr_pct,
       ROUND(SUM(spend) / NULLIF(SUM(clicks), 0), 2)                    AS cpc
FROM ad_spend
GROUP BY channel, campaign
ORDER BY spend DESC;

--2. How is the budget distributed across channels, and which channels get the most attention?

SELECT channel,
       SUM(impressions) AS impressions,
       SUM(clicks)      AS clicks,
       SUM(spend)       AS spend,
       ROUND(SUM(spend) * 100.0 / (SELECT SUM(spend) FROM ad_spend), 2) AS spend_share_pct,
       ROUND(SUM(clicks) * 100.0 / NULLIF(SUM(impressions), 0), 2)      AS ctr_pct,
       ROUND(SUM(spend) / NULLIF(SUM(clicks), 0), 2)                    AS cpc
FROM ad_spend
GROUP BY channel
ORDER BY spend DESC;

--3. What does each campaign cost per signup and per paying customer, what revenue does it earn, 
--and is it profitable?

SELECT s.channel,
       s.campaign,
       s.spend,
       g.signups,
       g.paying_customers,
       g.revenue,
       ROUND(s.spend / g.signups, 2)                          AS cost_per_signup,
       ROUND(s.spend / NULLIF(g.paying_customers, 0), 2)      AS cac,
       ROUND(g.revenue / s.spend, 2)                          AS roas,
       ROUND((g.revenue - s.spend) * 100.0 / s.spend, 2)      AS roi_pct,
       ROUND(s.spend * 100.0 / (SELECT SUM(spend) FROM ad_spend), 2) AS spend_share_pct,
       ROUND(g.revenue * 100.0 / (SELECT SUM(revenue_first_90_days)
                                  FROM signups
                                  WHERE channel_type = 'Paid ads'), 2) AS revenue_share_pct,
       CASE WHEN g.revenue > s.spend THEN 'Profitable'
            WHEN g.revenue = s.spend THEN 'Break-even'
            ELSE 'Loss-making' END                            AS status
FROM (SELECT channel, campaign, SUM(spend) AS spend
      FROM ad_spend
      GROUP BY channel, campaign) s
JOIN (SELECT channel, campaign,
             COUNT(*)                     AS signups,
             SUM(is_paying)               AS paying_customers,
             SUM(revenue_first_90_days)   AS revenue
      FROM signups
      WHERE channel_type = 'Paid ads'
      GROUP BY channel, campaign) g
  ON s.channel = g.channel AND s.campaign = g.campaign
ORDER BY roas DESC;

--4.What does each channel cost per signup and per paying customer, what revenue does it earn, 
--and is it profitable?

SELECT s.channel,
       s.spend,
       g.signups,
       g.paying_customers,
       g.revenue,
       ROUND(s.spend / g.signups, 2)                          AS cost_per_signup,
       ROUND(s.spend / NULLIF(g.paying_customers, 0), 2)      AS cac,
       ROUND(g.revenue / s.spend, 2)                          AS roas,
       ROUND((g.revenue - s.spend) * 100.0 / s.spend, 2)      AS roi_pct,
       ROUND(s.spend * 100.0 / (SELECT SUM(spend) FROM ad_spend), 2) AS spend_share_pct,
       ROUND(g.revenue * 100.0 / (SELECT SUM(revenue_first_90_days)
                                  FROM signups
                                  WHERE channel_type = 'Paid ads'), 2) AS revenue_share_pct
FROM (SELECT channel, SUM(spend) AS spend
      FROM ad_spend
      GROUP BY channel) s
JOIN (SELECT channel,
             COUNT(*)                     AS signups,
             SUM(is_paying)               AS paying_customers,
             SUM(revenue_first_90_days)   AS revenue
      FROM signups
      WHERE channel_type = 'Paid ads'
      GROUP BY channel) g
  ON s.channel = g.channel
ORDER BY roas DESC;

--5. Where do users drop off from impressions to clicks, signups and paying subscribers?

SELECT s.channel,
       s.campaign,
       s.impressions,
       s.clicks,
       g.signups,
       g.paying_customers,
       ROUND(s.clicks * 100.0 / s.impressions, 2)           AS impression_to_click_pct,
       ROUND(g.signups * 100.0 / s.clicks, 2)               AS click_to_signup_pct,
       ROUND(g.paying_customers * 100.0 / g.signups, 2)     AS signup_to_paid_pct
FROM (SELECT channel, campaign,
             SUM(impressions) AS impressions,
             SUM(clicks)      AS clicks
      FROM ad_spend
      GROUP BY channel, campaign) s
JOIN (SELECT channel, campaign,
             COUNT(*)         AS signups,
             SUM(is_paying)   AS paying_customers
      FROM signups
      WHERE channel_type = 'Paid ads'
      GROUP BY channel, campaign) g
  ON s.channel = g.channel AND s.campaign = g.campaign
ORDER BY s.impressions DESC;

--6. How do monthly and annual plan customers differ in volume and revenue?

SELECT plan,
       channel,
       COUNT(*)                                AS customers,
       SUM(revenue_first_90_days)              AS revenue,
       ROUND(AVG(revenue_first_90_days), 2)    AS revenue_per_customer,
       ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM signups WHERE is_paying = 1), 2) AS customer_share_pct
FROM signups
WHERE is_paying = 1
GROUP BY plan, channel
ORDER BY plan, customers DESC;

--7. How do spend, CAC and ROAS change month to month?

SELECT s.spend_month                                        AS month,
       s.channel,
       s.spend,
       COALESCE(g.signups, 0)                               AS signups,
       COALESCE(g.paying_customers, 0)                      AS paying_customers,
       COALESCE(g.revenue, 0)                               AS revenue,
       ROUND(s.spend / NULLIF(g.paying_customers, 0), 2)    AS cac,
       ROUND(COALESCE(g.revenue, 0) / s.spend, 2)           AS roas
FROM (SELECT spend_month, channel, SUM(spend) AS spend
      FROM ad_spend
      GROUP BY spend_month, channel) s
LEFT JOIN (SELECT signup_month, channel,
                  COUNT(*)                     AS signups,
                  SUM(is_paying)               AS paying_customers,
                  SUM(revenue_first_90_days)   AS revenue
           FROM signups
           WHERE channel_type = 'Paid ads'
           GROUP BY signup_month, channel) g
       ON s.spend_month = g.signup_month AND s.channel = g.channel
ORDER BY s.spend_month, s.channel;

--8. How much of the customer base comes from organic and referral, without ad spend?

SELECT signup_month                                  AS month,
       channel,
       COUNT(*)                                      AS signups,
       SUM(is_paying)                                AS paying_customers,
       ROUND(SUM(is_paying) * 100.0 / COUNT(*), 2)   AS signup_to_paid_pct,
       SUM(revenue_first_90_days)                    AS revenue
FROM signups
WHERE channel_type = 'Non-paid'
GROUP BY signup_month, channel
ORDER BY channel, signup_month;

--9. What are the overall headline numbers?

SELECT a.total_spend,
       g.ad_revenue,
       ROUND(g.ad_revenue / a.total_spend, 2)                    AS roas,
       g.ad_paying_customers,
       ROUND(a.total_spend / g.ad_paying_customers, 2)           AS paid_cac,
       ROUND(g.nonpaid_signups * 100.0 / g.all_signups, 2)       AS nonpaid_signup_share_pct,
       ROUND(g.nonpaid_payers * 100.0 / g.all_payers, 2)         AS nonpaid_payer_share_pct
FROM (SELECT SUM(spend) AS total_spend
      FROM ad_spend) a
CROSS JOIN (SELECT SUM(CASE WHEN channel_type = 'Paid ads' THEN revenue_first_90_days ELSE 0 END) AS ad_revenue,
                   SUM(CASE WHEN channel_type = 'Paid ads' THEN is_paying ELSE 0 END)             AS ad_paying_customers,
                   SUM(CASE WHEN channel_type = 'Non-paid' THEN 1 ELSE 0 END)                     AS nonpaid_signups,
                   SUM(CASE WHEN channel_type = 'Non-paid' THEN is_paying ELSE 0 END)             AS nonpaid_payers,
                   COUNT(*)                                                                       AS all_signups,
                   SUM(is_paying)                                                                 AS all_payers
            FROM signups) g;