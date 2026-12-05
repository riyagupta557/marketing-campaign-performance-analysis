CREATE SCHEMA marketing;
SET search_path TO marketing;

DROP TABLE IF EXISTS signups  CASCADE;
DROP TABLE IF EXISTS ad_spend CASCADE;

CREATE TABLE ad_spend (
    spend_date   DATE          NOT NULL,
    channel      VARCHAR(30)   NOT NULL,
    campaign     VARCHAR(50)   NOT NULL,
    impressions  INTEGER       NOT NULL,
    clicks       INTEGER       NOT NULL,
    spend        NUMERIC(10,2) NOT NULL,
    spend_month  CHAR(7)       NOT NULL
);


CREATE TABLE signups (
    user_id                 INTEGER PRIMARY KEY,
    signup_date             DATE          NOT NULL,
    channel                 VARCHAR(30)   NOT NULL,
    campaign                VARCHAR(50)   NOT NULL,
    subscription_start_date DATE,
    plan                    VARCHAR(10),
    revenue_first_90_days   NUMERIC(8,2)  NOT NULL,
    signup_month            CHAR(7)       NOT NULL,
    is_paying               SMALLINT      NOT NULL CHECK (is_paying IN (0, 1)),
    channel_type            VARCHAR(10)   NOT NULL,
    days_to_subscribe       INTEGER
);

SELECT * FROM ad_spend;
SELECT * FROM signups;




