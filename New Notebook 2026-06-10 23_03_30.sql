-- Databricks notebook source
SELECT current_date;
SELECT '03 June 2026' AS current_date;
SELECT current_date () - 1 AS yesterday_dt;
SELECT current_date () + 5 AS future_dt;
SELECT current_timestamp AS date_time;
SELECT current_date (2026-06-03) AS dt;

Date Functions
-- Extract date parts and format the current date
SELECT
    current_date() AS today_dt,
    year(current_date()) AS year,
    month(current_date()) AS month,
    monthname(current_date()) AS month_name,
    date_format(current_date(), 'yyyyMM') AS month_id;

-- Convert timestamp from UTC to GMT+2
SELECT convert_timezone('UTC', 'GMT+2', current_timestamp()) AS `datetime`;

-- Difference between two dates
SELECT datediff(current_date(), date_sub(current_date(), 3)) AS days_diff;

-- Subtract 2 days from the current date
SELECT date_sub(current_date(), 2) AS trans_dt;

-- Add 5 days to a given date
SELECT date_add(to_date('2026-01-01'), 5) AS break_up_dt;
