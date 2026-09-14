
# PLAYBEAT LEADPULSE v3 - Super Admin + Seats + Lead Router

![Logo](/public/logo-playbeat.jpeg)

**Live Branding as per your images:** Dark neon #040812 + blue #0066ff + yellow #ffcc00 heartbeat

## Super Admin (you set)
- Email: admin@playbeat.live
- Password: playbeat1122
- Role: SUPER_ADMIN - full authority to create employees, assign seats, route leads, edit landing

## Seats - 4 Seats for 1000 Leads
- Seat One (Seat 1) - 250 leads max → Employee One emp1@playbeat.live / playbeat1122
- Seat Two (Seat 2) - 250 leads → Employee Two emp2@playbeat.live / playbeat1122
- Seat Three (Seat 3) - 250 leads → Employee Three emp3@playbeat.live / playbeat1122 (WhatsApp team)
- Seat Four (Seat 4) - 250 leads → Employee Four emp4@playbeat.live / playbeat1122 (Calling team)

## Database - Neon
Connected to Neon:
```
postgresql://neondb_owner:npg_YfErWsIBK3D8@ep-royal-feather-aei4avdp-pooler.c-2.us-east-2.aws.neon.tech/neondb?sslmode=require&channel_binding=require
```

## Quick Start Local
```bash
git clone https://github.com/uzzirulzz-cyber/Playbeatpulselead.git
cd Playbeatpulselead
npm install
npx prisma migrate dev --name init_playbeat_v3
node src/seed.js
npm start
# Dashboard: http://localhost:3000/index.html
# Landing: http://localhost:3000/landing.html
```

## Push to GitHub
Repo: https://github.com/uzzirulzz-cyber/Playbeatpulselead
```bash
git init
git add .
git commit -m "PLAYBEAT LEADPULSE v3 - Super Admin admin@playbeat.live / playbeat1122 + 4 seats + router + calling + landing as per images"
git branch -M main
git remote add origin https://github.com/uzzirulzz-cyber/Playbeatpulselead.git
git push -u origin main
```

If you need force push (repo empty):
```bash
git push -u origin main --force
```

## Deploy to Vercel / Render / Railway
Set env var DATABASE_URL to your Neon URL.
Build: npm install && npx prisma generate
Start: npm start

## Features
- Landing Page /landing.html - as per your image YOUR WORLD OF LEAD POSSIBILITIES - password protected by Super Admin
- Dashboard /index.html - Super Admin login required, employees see only their seat leads
- Lead Router: Round Robin 250 each, Score Based high score Seat 1, Channel Split Email Seat1 WhatsApp Seat3 Calling Seat4
- Email: Nodemailer Gmail App Password FREE + warmup Day1 20 → Day30 1000
- WhatsApp: wa.me generator compliant FREE
- Calling: Real-time Socket.io + Twilio PSTN or Mock/WebRTC free mode
- SOLID Architecture: EnhancedDiscovery multi-tag x4 + Nominatim 10km = 1500-2000 URLs, contact-page crawler 3x emails, validation + SHA256 dedup + scoring

## Super Admin Flow
1. Login admin@playbeat.live / playbeat1122
2. Employees & Seats tab -> Create employees -> Assign Seat 1/2/3/4
3. Create Campaign Pakistan Real Estate 1000
4. Start Campaign -> generates leads
5. Lead Router tab -> Route 1000 leads -> 250 each seat
6. Employees login -> see only their 250 leads -> Email/WhatsApp/Calling per seat
