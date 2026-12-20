# Chikafu back end (Backstage)

Neon project `chikafu` (aws-eu-central-1), branch `main`, database `neondb`.

- Auth (Better Auth): https://ep-dry-cake-bg1doomj.neonauth.c-9.eu-central-1.aws.neon.tech/neondb/auth
- Data API: https://ep-dry-cake-bg1doomj.apirest.c-9.eu-central-1.aws.neon.tech/neondb/rest/v1
- Trusted origins: https://www.chikafu.org, https://chikafu.org
- Schema: `schema.sql` (tables `cms` and `admins`, row level security: anyone can read, only admins can write).
- The first account to call `claim_admin()` becomes the admin.

No passwords or connection strings are stored in this repo.

## Backstage (admin)

Open `https://www.chikafu.org/#admin`, use the Admin link in the footer, or Admin in the side menu.

- Sign in with a Neon Auth account. The first account to press "First time? Create the admin account" becomes the admin (`claim_admin()`).
- To add another admin: have them create an account, then in Neon run `insert into public.admins(user_id,email) select id::text, email from neon_auth."user" where email='them@example.com';` (check the user table name in your project first).
- Edits are saved as rows in `public.cms` with key `type--id` (for example `hero--b0`, `arts--nabc123`). Deleting a base item stores `deleted=true`; "Restore original" removes the row.
- Visitors read rows with the anonymous role; only admins can write (row level security).
- Demo gate (`demo` / `chikafu2026`) saves to the browser only. It is not real security.
