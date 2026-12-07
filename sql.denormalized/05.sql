SELECT tag, count(*) AS count
FROM (
    SELECT DISTINCT
        t.data->>'id' AS id_tweets,
        tags.tag
    FROM tweets_jsonb AS t
    CROSS JOIN LATERAL (
        SELECT '#' || (h.item->>'text') AS tag
        FROM jsonb_array_elements(COALESCE(
            t.data #> '{extended_tweet,entities,hashtags}',
            t.data #> '{entities,hashtags}'
        )) AS h(item)

        UNION ALL

        SELECT '$' || (s.item->>'text') AS tag
        FROM jsonb_array_elements(COALESCE(
            t.data #> '{extended_tweet,entities,symbols}',
            t.data #> '{entities,symbols}'
        )) AS s(item)
    ) AS tags
    WHERE t.data->>'lang' = 'en'
      AND to_tsvector(
            'english',
            COALESCE(t.data #>> '{extended_tweet,full_text}', t.data->>'text')
          ) @@ to_tsquery('english', 'coronavirus')
) AS tweet_tag_pairs
GROUP BY tag
ORDER BY count DESC, tag
LIMIT 1000;
