# AeroCareer India

AeroCareer India is an aviation careers discovery platform for Indian airline jobs.

## Live architecture

- Frontend: `index.html`
- Database: Supabase
- Public hosting: Vercel
- Job/airline data: Supabase tables (`jobs`, `airlines`)
- Local fallback: `data/jobs.json` so the prototype still renders if Supabase is temporarily unreachable.

## Supabase

The frontend is configured for the existing AeroCareer Supabase project using the public publishable key. Never put a service-role/secret key in the browser.

The website dynamically reads the `airlines` and `jobs` tables. User features use Supabase Auth plus `profiles`, `saved_jobs`, `applications`, and `job_alerts`.

## Updating jobs

Add/edit jobs in the Supabase `jobs` table. The public website will load the changes without editing HTML.

Set `verified_live` to true only when the vacancy has genuinely been checked. Otherwise the site labels it `Source Linked`.

## Deployment

This is a static frontend and can be deployed directly to Vercel. After connecting this GitHub repository to Vercel, commits to the production branch automatically redeploy the site.
