# How This Site Works — briandudkiewicz.com

A plain-English guide to Brian Dudkiewicz's portfolio website: what runs it,
where everything lives, and how to fix it — no assistant required.

_Last updated: December 23, 2026._

---

## The short version

- The **public website** is a static site (plain HTML/CSS/JavaScript files)
  hosted free on **GitHub Pages**.
- The **admin page** (where Brian edits the site) saves its changes to a
  **Supabase** database. The public site reads from Supabase when it can.
- If Supabase is ever down, paused, or deleted, **the public site keeps
  working** from a complete copy of the catalogue built into the site files
  themselves. The backend can break; the website can't (short of GitHub or
  the domain breaking — see the checklist at the end).
- The **domain** (briandudkiewicz.com) is registered at **Squarespace** for
  now, with a move to **Porkbun** planned for June 2027.

---

## GitHub (the website files)

- **Repository:** `briandudkiewicz/briandudkiewicz.com` (public) —
  https://github.com/briandudkiewicz/briandudkiewicz.com
- **Owner:** Brian's GitHub account, username **briandudkiewicz**.
- **Andrew** (username **acmyers-cloud**) is a collaborator with push access.
- **Publishing = pushing to the `main` branch.** GitHub Pages redeploys
  automatically, usually within about a minute. There is no separate
  "publish" step and no build server to manage.
- The site is served at:
  - https://briandudkiewicz.com (the real address)
  - https://briandudkiewicz.github.io/briandudkiewicz.com/ (the GitHub
    mirror — same site, useful if the domain ever misbehaves)
- The repo root contains: `index.html` (the whole public site),
  `assets/` (photos, plus smaller `assets/thumbs/` versions), `admin/`
  (the admin page), `README.md` (this guide), and `CNAME` (see below).

> ## ⚠️ THE CNAME FILE — READ THIS FIRST
>
> The repo root must **always** contain a file named **`CNAME`** whose
> entire content is exactly:
>
> ```
> briandudkiewicz.com
> ```
>
> GitHub Pages uses this file to know the site answers to the custom
> domain. **If `CNAME` is deleted or renamed, the custom domain breaks
> and briandudkiewicz.com will 404** (the github.io mirror keeps
> working). This actually happened once, on December 22, 2026, when a
> publishing tool rebuilt the repo without it. Any script or tool that
> rewrites the repo's file tree must include `CNAME` (and `admin/`).
> If the domain ever stops working, check this file first.

---

## Domain & DNS (Squarespace, for now)

- **Registrar:** Squarespace. The domain **auto-renews**; the current
  term expires **January 7, 2027**.
- The **Squarespace Professional Plan** renews **August 14, 2027**.
- **DNS records** (managed at Squarespace) point the domain at GitHub:
  - Four **A records** on the apex (`@`) with GitHub Pages' addresses:
    `185.199.108.153`, `185.199.109.153`, `185.199.110.153`,
    `185.199.111.153`
  - A **CNAME record** for `www` pointing to `briandudkiewicz.github.io`
  - **Zoho MX records** for email — **these must be preserved** in any
    DNS change, or email to the domain breaks.
- **HTTPS:** GitHub issues the site's certificate (Let's Encrypt)
  automatically. Once the certificate shows as provisioned in the repo's
  **Settings → Pages**, tick **"Enforce HTTPS"** there.
- **THE PLAN — June 2027:** transfer the domain registration to
  **Porkbun** (~US$11.81/year), then cancel the Squarespace Professional
  Plan before its August 14, 2027 renewal. **Do not cancel Squarespace
  before the transfer completes** — the DNS records live there until the
  domain moves. A reminder is set for June 1, 2027.

---

## Supabase (the admin's database)

- **Project name:** `briandudkiewicz.com`
- **Project ref:** `frhrguxrhbbeqiikmvha`
- **Address:** https://frhrguxrhbbeqiikmvha.supabase.co
- **Region:** Canada Central. **Plan:** Free.
- **Owner:** Brian's Supabase organization ("Brian Dudkiewicz") — Brian
  signs in to Supabase with his GitHub account.
- **Tables:**
  - `productions` — every production (the 25 Selected Works plus the
    full Productions index)
  - `production_images` — the photos for each production
  - `press_quotes` — the set-design review quotes
  - `site_content` — the About text
  - `page_views` — anonymous viewership counts (see "Viewership stats"
    below; created by `stats.sql`, not by the seed)
- **Storage:** one bucket, `production-images`, holds photos uploaded
  through the admin.
- **Who can change what (row-level security):** only
  **brian.dudkiewicz@gmail.com** and **acmyers@gmail.com** can write.
  The public can read published rows using the site's **publishable key**
  (`sb_publishable_…`), which is printed inside the site and admin files
  and is designed to be public — it cannot write anything.
- **Keep-alive:** free Supabase projects pause after about a week with
  no activity, so the project is pinged every 3 days to keep it awake.
- **If it pauses anyway:** the public site is unaffected (it uses its
  built-in copy). To wake the project, sign in at supabase.com, open the
  project, and click **Restore** — then the admin works again.

---

## The admin page

- **Address:** https://briandudkiewicz.com/admin/
- **Sign in** with a magic link (an email sign-in link) **or** with
  email + password. Only the two email addresses above can get in.
  - Supabase's built-in email sending is rate-limited, so if sign-in
    links stop arriving during heavy testing, use the password sign-in.
  - **Set password** (Account, in the sidebar menu): after signing in
    by magic link, you can set or change your own password there.
- **What it edits:** productions, photos, the homepage slots, the
  About text, and press quotes. The **homepage line** — the short line
  under Brian's name on the homepage — is edited in the admin's About
  card, above the About text, and stored in `site_content` alongside it. Clicking a production opens its own
  editor screen (Back returns to the list). Inside the editor:
  - **Credits are plain fields** — one Role + Name row per credit,
    with add/remove buttons. No JSON to type.
  - **Press quotes live in the production's editor**, under its
    photos — there is no separate quotes page.
  - The **slug** (the production's web address) is made automatically
    from the title and stays locked; **Edit slug** unlocks it, with a
    warning that changing it breaks existing links.
  - **In Selected Works** sits at the top of the editor. Its order
    number works like an insert: pick position 2 and the production
    that was at 2 (and everything below it) shifts down one. The
    selected list is always renumbered 1, 2, 3… with no duplicates or
    gaps, and removing a production closes its gap.
  - **Status** is colour-coded everywhere (green Published, amber
    Draft, grey Archived), and productions in Selected Works carry an
    **"On the site"** marker, so it's obvious what the public can see.
  - The main image is chosen with the **Main** button on a photo —
    there is no image-URL field to fill in. The **homepage slot** is
    set in one place: the **Homepage hero** section of the editor,
    where the Slot 1–4 / Clear buttons apply right away (no Save
    needed) and the hero caption fields sit alongside them.
  - **Prev / Next** buttons at the top of the editor step through
    the productions in the list's current order, wrapping around at
    the ends; if you have unsaved changes, they ask before switching.
  - A new production can start with the **"Photographs coming soon"
    placeholder** image, so it never sits empty before photos arrive.
  - Adding a **video URL** switches that production's page to the
    video layout (Watch trailer button, wide player); the editor
    shows a "Video layout active" marker when one is set.
- **Photos** are optimized on upload by default: resized to a maximum
  of 2400px on the long edge and saved as JPEG at quality 0.82. The
  checkbox can be unticked to upload an original untouched.
- The admin also contains a **Site guide** (a built-in copy of this
  document), a **Status** card (domain, plan, and database facts), an
  **Archive** inventory of the old Squarespace site, and a **Stats**
  view (next section).

---

## Viewership stats

- The public site quietly records **anonymous page views** — which
  page or production was opened, and the visitor's rough country and
  city (from their IP address; nothing is stored that identifies a
  person). No cookies are set for this.
- Views land in the **`page_views`** table, and the admin's **Stats**
  view shows the last 30 days: total views, visits by day, top
  productions, and views by country and city.
- **One-time setup:** run **`stats.sql`** once in the Supabase SQL
  Editor. Until then, nothing is recorded and the Stats view shows a
  "Stats aren't set up yet" note — the site itself is completely
  unaffected either way.
- **Privacy shape:** the public can only *add* rows to `page_views`,
  never read them. Only the two admin accounts can read the stats.

---

## The seed & the built-in fallback

- **`seed.sql`** (kept in the project folder with the site files) is a
  complete snapshot of the catalogue — all productions, photos, quotes,
  and the About text — written as database commands.
- It had to be **run once** in the Supabase dashboard
  (**SQL Editor → paste → Run**) to load the database — **done on
  December 23, 2026; the database is live** and the public site reads
  from it. (Before it ran, the database was empty and the public site
  simply used its built-in copy — which is why the site looks complete
  either way.)
- **How the public site loads:** on every visit it first asks Supabase
  for the current data. If anything goes wrong — no answer, an error,
  an empty database — it silently uses the built-in copy instead.
- **Re-running the seed** resets the database to the seed's snapshot.
  Edits made in the admin after the seed ran would be overwritten, so
  treat re-running it as a reset, not an update.

---

## Keeping content and code in sync

Two kinds of changes, two different doors — they never mix:

- **Content** (productions, photos, quotes, the About text) is edited
  **only** in the Supabase admin (or through its API). Never edit the
  catalogue data baked into `index.html` to change content: the live
  site reads the database anyway, and the next time the built-in
  fallback is regenerated, hand edits inside the file would be erased.
- **Code and design** (layout, styling, how the site behaves) change
  **only** through GitHub: edit the site files and push. The admin
  cannot change how the site looks or works.
- The catalogue built into `index.html` is a **snapshot of the
  database**, taken when it was last generated. It drifts out of date
  as the admin is edited. Regenerate it after major content changes,
  or roughly monthly, from the live database, so the emergency
  fallback stays close to the real site.
- **Never re-run `seed.sql`.** It was the one-time load on
  December 23, 2026. Running it again would overwrite everything
  edited in the admin since then.

---

## Editing the site, step by step

1. Go to https://briandudkiewicz.com/admin/ and sign in.
2. Make your changes (a production, photos, the About text, quotes).
   They save to the database as you go — there is **no publish
   button**.
3. The public site picks database changes up on the next page load.
4. Note the one exception: the site's **built-in fallback copy** only
   changes when the site files themselves are edited and pushed to
   GitHub. If the database ever had to be rebuilt from scratch, the
   fallback is what the world sees in the meantime.

---

## Where the credentials live

Pointers only — **no passwords are written in this document, and none
should ever be added to it.**

- **GitHub** (repo, publishing): Brian's GitHub account
  (`briandudkiewicz`); Andrew's account (`acmyers-cloud`) has push
  access.
- **Supabase** (database, admin users): Brian's Supabase account
  (signed in via his GitHub).
- **Domain & DNS**: Brian's Squarespace account (until the Porkbun
  transfer in June 2027).
- **Admin sign-in**: Brian's and Andrew's email addresses; **Andrew's
  admin password is stored in Andrew's own password vault** (Secure
  Vault entry for briandudkiewicz.com/admin).

---

## Recovery

### Lost admin access

1. Sign in to the Supabase dashboard with Brian's account.
2. Open the project → **Authentication → Users**.
3. From there you can send a password reset or delete and re-create
   the user (tick "auto confirm" so no email is needed). The email
   address must be one of the two allowed addresses, or the database
   will still refuse writes.
4. Or: sign in to the admin by magic link and use **Set password** on
   the Account page.

### The site is down — check in this order

1. **Is `CNAME` in the repo root?** (Contents exactly
   `briandudkiewicz.com`.) Its absence is the most likely cause.
2. **GitHub repo → Settings → Pages:** is the custom domain still set,
   and is the latest build/deploy succeeding?
3. **DNS at Squarespace:** are the four A records, the `www` CNAME,
   and the Zoho MX records still there?
4. **Supabase paused?** Almost certainly *not* the cause — the site
   serves from its built-in copy without it. If the site is down, the
   problem is GitHub or DNS, not Supabase.

---

## The old Squarespace site archive

- The complete old site was captured before the move: **62 pages, 558
  unique photos, 869 files, about 417 MB**, in one zip file.
- **Master copy: Brian's Google Drive** — the file
  **"briandudkiewicz.com - Squarespace archive 2026-12-22.zip"**:
  https://drive.google.com/file/d/1uA2_T2k7zkXLixAWnE0_p6xiPaSGMWIX/view?usp=drivesdk
  A second copy, byte-identical (437,337,743 bytes), is held in
  Andrew's Muse project folder (`brian-website/archive/squarespace-archive.zip`).
- The admin's **Archive** section lists every archived page and photo
  count, marked "On the site" or "Archive only."
- The archive is a **safety copy only** — nothing from it is published
  without approval.
- One gap, by construction: the archive was captured from the public
  site, so photos Brian uploaded to Squarespace but **never placed on
  a page are not in it**. Those exist only in the Squarespace account
  — another reason not to cancel Squarespace until the domain transfer
  is done.
