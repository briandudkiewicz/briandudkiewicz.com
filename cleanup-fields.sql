-- cleanup-fields.sql
-- Split the composite one-line `company` strings (inherited from the old
-- site's data) into proper company / venue / city values.
--
-- Targeted UPDATEs only, one per production, each guarded by the row's
-- current company value: if a row has already been cleaned (or edited in
-- the admin since this file was written) its guard no longer matches and
-- the UPDATE is a no-op, so the file is safe to re-run. It touches ONLY
-- company / venue / city — no other column, no DELETE, no INSERT.
-- This is NOT the seed and must never be replaced by a seed re-run.
--
-- Rows whose split is ambiguous are deliberately NOT in this file;
-- see cleanup-fields-review.md.

BEGIN;

-- A Room of My Own (2016)
UPDATE productions SET company = 'Abingdon Theatre Company', venue = NULL, city = 'New York' WHERE id = '886dabee-8506-413d-a0b9-c4eb87042b4a' AND company = 'Abingdon Theatre Company, New York';

-- Bad Jews (2016)
UPDATE productions SET company = 'The Segal Centre for Performing Arts', venue = NULL, city = 'Montreal' WHERE id = '5d8843c3-e8ff-4575-8ff9-705d49d7d2b3' AND company = 'The Segal Centre for Performing Arts, Montreal';

-- Indecent (2019)
UPDATE productions SET company = 'The Segal Centre', venue = NULL, city = 'Montreal' WHERE id = '46aff038-eead-405d-bf2f-d02b51acb64d' AND company = 'The Segal Centre, Montreal';

-- Million Dollar Quartet (2017)
UPDATE productions SET company = 'Segal Centre for Performing Arts / Place des Arts', venue = NULL, city = 'Montreal' WHERE id = '5bd5e3b5-3a11-42ad-a4cc-afae0c7f2953' AND company = 'Segal Centre for Performing Arts / Place des Arts, Montreal';

-- The Last Five Years (2020)
UPDATE productions SET company = 'Neptune Theatre', venue = NULL, city = 'Halifax' WHERE id = '89ba57fb-5338-4b68-9b8d-31b4e2356ff3' AND company = 'Neptune Theatre, Halifax';

-- Titanic (2019)
UPDATE productions SET company = 'The Grand Theatre', venue = NULL, city = 'London' WHERE id = 'b02e5a90-f391-4175-bf55-e4400e15f13c' AND company = 'The Grand Theatre, London';

-- Imagining Madoff (2019)
UPDATE productions SET company = 'Theatre Row', venue = NULL, city = 'NYC' WHERE id = 'ed4e7aed-8c46-4a6d-b841-b8144a1bc3fd' AND company = 'Theatre Row, NYC';

-- A Strange Loop (2025)
UPDATE productions SET company = 'Musical Stage Company · Soulpepper · Crow’s Theatre · TO Live', venue = 'Young Centre', city = 'Toronto' WHERE id = '045a3b0c-e30a-46c8-bf80-8c0670931b64' AND company = 'Musical Stage Company · Soulpepper · Crow’s Theatre · TO Live — Young Centre, Toronto, 2025';

-- April Fools (2022)
UPDATE productions SET company = 'The Segal Centre', venue = 'Sylvan Adams Theatre', city = 'Montreal' WHERE id = 'a353ca98-438c-4a34-b7ce-105c661869c9' AND company = 'The Segal Centre — Sylvan Adams Theatre, Montreal, 2022';

-- Clue: On Stage (2025)
UPDATE productions SET company = 'The Segal Centre', venue = 'Sylvan Adams Theatre', city = 'Montreal' WHERE id = '275a3aa4-4945-46bd-8d17-44d9991bc190' AND company = 'The Segal Centre — Sylvan Adams Theatre, Montreal, 2025';

-- Prayer for the French Republic (2023)
UPDATE productions SET company = 'The Segal Centre', venue = 'Sylvan Adams Theatre', city = 'Montreal' WHERE id = '90a710da-ccb7-4f34-8647-960b4030bc49' AND company = 'The Segal Centre — Sylvan Adams Theatre, Montreal, 2023';

-- Billy Elliot (2023)
UPDATE productions SET company = 'Neptune Theatre', venue = 'Fountain Hall', city = 'Halifax' WHERE id = 'b2e89e33-1fab-456c-ac93-599f00a9475c' AND company = 'Neptune Theatre — Fountain Hall, Halifax, 2023';

-- Controlled Damage (2023)
UPDATE productions SET company = 'The Grand Theatre', venue = 'Spriet Stage', city = 'London' WHERE id = 'b4ef6c9b-f8e2-40ef-b2ad-bb74cbe4a4c9' AND company = 'The Grand Theatre — Spriet Stage, London, 2023';

-- Jukebox Hero (2019)
UPDATE productions SET company = 'Annerin Productions', venue = 'Ed Mirvish Theatre', city = 'Toronto' WHERE id = '6e67812b-2658-4866-85cd-cc8b10c5795c' AND company = 'Annerin Productions — Ed Mirvish Theatre, Toronto, 2019';

-- Othello (2026)
UPDATE productions SET company = 'Stratford Festival', venue = 'Tom Patterson Theatre', city = NULL WHERE id = '68d0cc61-3408-46a4-8931-c52d0a39dddc' AND company = 'Stratford Festival — Tom Patterson Theatre, 2026';

COMMIT;
