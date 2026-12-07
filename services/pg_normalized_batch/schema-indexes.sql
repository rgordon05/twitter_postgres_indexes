
CREATE INDEX IF NOT EXISTS tweet_tags_tag_id_idx
    ON tweet_tags (tag, id_tweets);

CREATE INDEX IF NOT EXISTS tweet_tags_id_tag_idx
    ON tweet_tags (id_tweets, tag);

CREATE INDEX IF NOT EXISTS tweets_id_lang_idx
    ON tweets (id_tweets) INCLUDE (lang);

CREATE INDEX IF NOT EXISTS tweets_text_english_gin_idx
    ON tweets USING gin (to_tsvector('english', text));
