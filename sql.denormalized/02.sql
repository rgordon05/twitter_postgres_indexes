SELECT tag, count(*) AS count
FROM (
    SELECT DISTINCT
        t.data->>'id' AS id_tweets,
        '#' || (h.hashtag->>'text') AS tag
    FROM tweets_jsonb AS t
    CROSS JOIN LATERAL jsonb_array_elements(
        COALESCE(
            t.data #> '{extended_tweet,entities,hashtags}',
            t.data #> '{entities,hashtags}'
        )
    ) AS h(hashtag)
    WHERE COALESCE(
        t.data #> '{extended_tweet,entities,hashtags}',
        t.data #> '{entities,hashtags}'
    ) @> '[{"text":"coronavirus"}]'::jsonb
) AS tweet_tag_pairs
GROUP BY tag
ORDER BY count DESC, tag
LIMIT 1000;
