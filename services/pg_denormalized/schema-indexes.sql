
CREATE INDEX IF NOT EXISTS tweets_jsonb_hashtags_gin_idx
    ON tweets_jsonb USING gin (
        (COALESCE(
            data #> '{extended_tweet,entities,hashtags}',
            data #> '{entities,hashtags}'
        )) jsonb_path_ops
    );

CREATE INDEX IF NOT EXISTS tweets_jsonb_text_english_gin_idx
    ON tweets_jsonb USING gin (
        to_tsvector(
            'english',
            COALESCE(data #>> '{extended_tweet,full_text}', data->>'text')
        )
    );
