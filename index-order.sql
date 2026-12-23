-- index-order.sql — Productions index ordering for briandudkiewicz.com
-- Run ONCE in the Supabase SQL Editor on Brian's project, the same way
-- stats.sql was run. Safe to re-run: the column add is guarded and every
-- UPDATE below simply restates the same value for the same production.
--
-- What it does:
--   1. Adds the column productions.index_order (int).
--   2. Seeds each production's manual index order with the résumé order
--      restored from the site's original baked-in index (Canada 1-47,
--      U.S. 1-21, Film & Television 1-3).
--
-- The public Productions index sorts by year, newest first; this number
-- then orders productions within their year (unnumbered rows sort after
-- numbered ones), and the title breaks any remaining tie. In the admin,
-- the Index order field on a production inserts it at the chosen
-- position in its region and renumbers the region 1..n.
--
-- Les Misérables and Rent get no number: they are Selected Works pages
-- only — they carry no region and do not appear in the Productions
-- index at all.

ALTER TABLE productions ADD COLUMN IF NOT EXISTS index_order int;


-- Canada (47 productions)
UPDATE productions SET index_order = 1 WHERE slug = 'annie';  -- Annie (2027)
UPDATE productions SET index_order = 2 WHERE slug = 'the-history-of-the-jewish-people-in-54-minutes';  -- The History of the Jewish People…in 54 Minutes! (2026)
UPDATE productions SET index_order = 3 WHERE slug = 'fiddler-on-the-roof';  -- Fiddler on the Roof (2026)
UPDATE productions SET index_order = 4 WHERE slug = 'othello';  -- Othello (2026)
UPDATE productions SET index_order = 5 WHERE slug = 'disneys-frozen-the-broadway-musical';  -- Disney’s Frozen: The Broadway Musical (2025)
UPDATE productions SET index_order = 6 WHERE slug = 'casey-and-diana';  -- Casey and Diana (2025)
UPDATE productions SET index_order = 7 WHERE slug = 'clue-on-stage';  -- Clue: On Stage (2025)
UPDATE productions SET index_order = 8 WHERE slug = 'a-strange-loop';  -- A Strange Loop (2025)
UPDATE productions SET index_order = 9 WHERE slug = 'disneys-frozen-the-broadway-musical-canadian-premiere';  -- Disney’s Frozen: The Broadway Musical (Canadian Premiere) (2024)
UPDATE productions SET index_order = 10 WHERE slug = 'dear-jack-dear-louise';  -- Dear Jack, Dear Louise (2024)
UPDATE productions SET index_order = 11 WHERE slug = 'king-james';  -- King James (2024)
UPDATE productions SET index_order = 12 WHERE slug = 'a-streetcar-named-desire';  -- A Streetcar Named Desire (2024)
UPDATE productions SET index_order = 13 WHERE slug = 'priscilla-queen-of-the-desert';  -- Priscilla Queen of the Desert (2024)
UPDATE productions SET index_order = 14 WHERE slug = 'the-marvellous-wonderettes';  -- The Marvellous Wonderettes (2024)
UPDATE productions SET index_order = 15 WHERE slug = 'a-year-with-frog-and-toad';  -- A Year with Frog and Toad (2024)
UPDATE productions SET index_order = 16 WHERE slug = 'an-american-hymnal-world-premiere';  -- An American Hymnal (World Premiere) (2024)
UPDATE productions SET index_order = 17 WHERE slug = 'angels-in-america';  -- Angels in America (2023)
UPDATE productions SET index_order = 18 WHERE slug = 'kinky-boots';  -- Kinky Boots (2023)
UPDATE productions SET index_order = 19 WHERE slug = 'billy-elliot';  -- Billy Elliot (2023)
UPDATE productions SET index_order = 20 WHERE slug = 'dear-jack-dear-louise-2';  -- Dear Jack, Dear Louise (2023)
UPDATE productions SET index_order = 21 WHERE slug = 'danny-and-delilah';  -- Danny and Delilah (2023)
UPDATE productions SET index_order = 22 WHERE slug = 'prayer-for-the-french-republic';  -- Prayer for the French Republic (2023)
UPDATE productions SET index_order = 23 WHERE slug = 'controlled-damage';  -- Controlled Damage (2023)
UPDATE productions SET index_order = 24 WHERE slug = 'the-jungle-book-world-premiere';  -- The Jungle Book (World Premiere) (2022)
UPDATE productions SET index_order = 25 WHERE slug = 'turn-the-page-kevin-wong-triple-bill';  -- Turn the Page — Kevin Wong Triple Bill (2022)
UPDATE productions SET index_order = 26 WHERE slug = 'jersey-boys';  -- Jersey Boys (2022)
UPDATE productions SET index_order = 27 WHERE slug = 'the-sound-of-music';  -- The Sound of Music (2022)
UPDATE productions SET index_order = 28 WHERE slug = 'lady-day-at-emersons-bar-and-grill';  -- Lady Day at Emerson’s Bar and Grill (2022)
UPDATE productions SET index_order = 29 WHERE slug = 'dixon-road-world-premiere';  -- Dixon Road (World Premiere) (2022)
UPDATE productions SET index_order = 30 WHERE slug = 'the-great-divide';  -- The Great Divide (2022)
UPDATE productions SET index_order = 31 WHERE slug = 'april-fools';  -- April Fools (2022)
UPDATE productions SET index_order = 32 WHERE slug = 'virginia-wolf-world-premiere';  -- Virginia Wolf (World Premiere) (2021)
UPDATE productions SET index_order = 33 WHERE slug = 'billy-bishop-goes-to-war';  -- Billy Bishop Goes to War (2022)
UPDATE productions SET index_order = 34 WHERE slug = 'the-last-five-years';  -- The Last Five Years (2020)
UPDATE productions SET index_order = 35 WHERE slug = 'never-not-once-canadian-premiere';  -- Never Not Once (Canadian Premiere) (2019)
UPDATE productions SET index_order = 36 WHERE slug = 'titanic';  -- Titanic (2019)
UPDATE productions SET index_order = 37 WHERE slug = 'indecent';  -- Indecent (2019)
UPDATE productions SET index_order = 38 WHERE slug = 'jukebox-hero';  -- Jukebox Hero (2019)
UPDATE productions SET index_order = 39 WHERE slug = 'newsies-drayton';  -- Newsies (2019)
UPDATE productions SET index_order = 40 WHERE slug = 'rocky-the-musical';  -- Rocky the Musical (2019)
UPDATE productions SET index_order = 41 WHERE slug = 'bad-jews-2';  -- Bad Jews (2018)
UPDATE productions SET index_order = 42 WHERE slug = 'jukebox-hero-north-american-premiere';  -- Jukebox Hero (North American Premiere) (2018)
UPDATE productions SET index_order = 43 WHERE slug = 'the-last-party';  -- The Last Party (2018)
UPDATE productions SET index_order = 44 WHERE slug = 'bad-jews';  -- Bad Jews (2016)
UPDATE productions SET index_order = 45 WHERE slug = 'million-dollar-quartet';  -- Million Dollar Quartet (2017)
UPDATE productions SET index_order = 46 WHERE slug = 'orphans';  -- Orphans (2017)
UPDATE productions SET index_order = 47 WHERE slug = 'boys-girls-other-mythological-creatures';  -- Boys, Girls, & Other Mythological Creatures (2017)

-- U.S. (21 productions)
UPDATE productions SET index_order = 1 WHERE slug = 'rounding-third';  -- Rounding Third (2021)
UPDATE productions SET index_order = 2 WHERE slug = 'meet-the-voyageurs-a-live-virtual-musical';  -- Meet the Voyageurs: A Live Virtual Musical
UPDATE productions SET index_order = 3 WHERE slug = 'imagining-madoff';  -- Imagining Madoff (2019)
UPDATE productions SET index_order = 4 WHERE slug = 'madagascar';  -- Madagascar (2019)
UPDATE productions SET index_order = 5 WHERE slug = 'cabaret';  -- Cabaret (2019)
UPDATE productions SET index_order = 6 WHERE slug = 'la-traviata';  -- La Traviata (2018)
UPDATE productions SET index_order = 7 WHERE slug = 'aint-misbehavin';  -- Ain’t Misbehavin (2018)
UPDATE productions SET index_order = 8 WHERE slug = 'lifex3';  -- Lifex3 (2018)
UPDATE productions SET index_order = 9 WHERE slug = 'the-revolutionists';  -- The Revolutionists (2018)
UPDATE productions SET index_order = 10 WHERE slug = 'hal-bee';  -- Hal & Bee (2018)
UPDATE productions SET index_order = 11 WHERE slug = 'newsies';  -- Newsies (2017)
UPDATE productions SET index_order = 12 WHERE slug = 'buyer-cellar';  -- Buyer & Cellar (2017)
UPDATE productions SET index_order = 13 WHERE slug = 'into-the-woods';  -- Into the Woods (2017)
UPDATE productions SET index_order = 14 WHERE slug = 'dragons-love-tacos';  -- Dragons Love Tacos (2017)
UPDATE productions SET index_order = 15 WHERE slug = 'little-shop-of-horrors';  -- Little Shop of Horrors (2016)
UPDATE productions SET index_order = 16 WHERE slug = 'murder-for-two';  -- Murder for Two (2016)
UPDATE productions SET index_order = 17 WHERE slug = 'fully-committed';  -- Fully Committed (2016)
UPDATE productions SET index_order = 18 WHERE slug = 'a-room-of-my-own';  -- A Room of My Own (2016)
UPDATE productions SET index_order = 19 WHERE slug = 'thrill-me';  -- Thrill Me (2015)
UPDATE productions SET index_order = 20 WHERE slug = 'in-the-blood';  -- In the Blood (2015)
UPDATE productions SET index_order = 21 WHERE slug = 'things-i-left-on-long-island';  -- Things I Left on Long Island (2014)

-- Film & Television (3 productions)
UPDATE productions SET index_order = 1 WHERE slug = 'muckland-feature-film';  -- Muckland (Feature Film) (2015)
UPDATE productions SET index_order = 2 WHERE slug = 'nuptials-feature-film';  -- Nuptials (Feature Film) (2018)
UPDATE productions SET index_order = 3 WHERE slug = 'lovit-music-video';  -- Lovit (Music Video) (2013)
