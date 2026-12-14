SELECT * FROM dim_assets;
SELECT * FROM dim_date;
SELECT * FROM fact_prices
LIMIT 10;

SELECT
    da."Company",
    da."Sector",
    dd."Date",
    fp."Open",
    fp."High",
    fp."Low",
    fp."Close",
    fp."Volume"
FROM fact_prices fp
JOIN dim_assets da
    ON fp."AssetID" = da."AssetID"
JOIN dim_date dd
    ON fp."DateID" = dd."DateID"
LIMIT 20;