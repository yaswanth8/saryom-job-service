-- How well a posting matches the candidate, as the job-search skill scored it
-- (3.0 and later): a 0-100 match score and the skills the posting asks for
-- that the resume lacks. The skill had both on every tracker row but never
-- uploaded them, so Saryom could not show or sort by them.
--
-- Both optional: rows typed in on the site, and rows from older uploads, have
-- no score. Gaps are stored as one comma-separated line; there are a handful
-- per row at most and nothing queries inside them.
ALTER TABLE application
    ADD COLUMN match_score INTEGER,
    ADD COLUMN skill_gaps  TEXT,
    ADD CONSTRAINT ck_application_match_score CHECK (match_score BETWEEN 0 AND 100);
