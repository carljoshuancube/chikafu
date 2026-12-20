# Chikafu back end (Backstage)

Neon project `chikafu` (aws-eu-central-1), branch `main`, database `neondb`.

- Auth (Better Auth): https://ep-dry-cake-bg1doomj.neonauth.c-9.eu-central-1.aws.neon.tech/neondb/auth
- Data API: https://ep-dry-cake-bg1doomj.apirest.c-9.eu-central-1.aws.neon.tech/neondb/rest/v1
- Trusted origins: https://www.chikafu.org, https://chikafu.org
- Schema: `schema.sql` (tables `cms` and `admins`, row level security: anyone can read, only admins can write).
- The first account to call `claim_admin()` becomes the admin.

No passwords or connection strings are stored in this repo.
