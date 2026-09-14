
# LeadForge Express - FREE 1000+ Leads Architecture

**100% Free, No Payment**

## Stack
- Node.js + Express
- Prisma + PostgreSQL (free tiers: Supabase, Neon, Railway)
- OSM Overpass API (FREE) for discovery of real businesses
- Cheerio + Axios for public website extraction (free)
- No paid search API, no scraping API

## How it reaches 1000 leads

1. Campaign created with target=1000 (or 250/500/2500/5000/10000)
2. POST /api/campaigns/:id/start creates Job status QUEUED
3. Worker:
   - Stage DISCOVERY: OverpassAdapter queries OpenStreetMap for businesses in city/country/industry (free, unlimited)
   - Each OSM element that has website tag -> stored as DiscoverySource
   - Stage FETCHING/EXTRACTING: Batch size 50, concurrency 5
   - For each sourceUrl: fetch public website HTML, extract:
     - Business email (mailto + visible)
     - Business phone
     - WhatsApp business link (wa.me, api.whatsapp.com)
     - Website, social URLs, company name
   - Validate email syntax + disposable + role
   - Deduplicate via SHA256 fingerprint
   - Score 0-100
   - Persist after each batch
   - Loop until progress >= targetCount OR sources exhausted -> SOURCE_EXHAUSTED (no fake data)

## Compliance
- Only public business info from public websites
- Respects User-Agent, rate limits
- No private emails, no personal WhatsApp, no auth bypass, no CAPTCHA bypass
- For personnel: only professional contact published for business

## Run
```
cp .env.example .env
npm install
npx prisma migrate dev
npm start   # api + dashboard at http://localhost:3000
npm run worker # in second terminal - processes jobs
```

## Free Hosting
- API: Render free / Fly.io / Railway
- DB: Supabase free (500MB) or Neon
- Worker: same service as API or separate worker dyno

## Extend with more FREE sources
Add adapters in src/adapters/:
- publicDirectoryAdapter: add public directories that allow bots (check robots.txt)
- Add Overpass tag mappings for more industries
- Add sitemap crawling for company sites

## Export
POST /api/leads/export { format:'csv'|'json', campaignId? }
CSV columns: Company, Industry, Country, City, Email, EmailStatus, Phone, WhatsApp, Website, LeadScore, Source, SourceUrl

Every number on dashboard comes from DB, not mock.
