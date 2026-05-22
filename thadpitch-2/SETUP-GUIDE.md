# Thad Young Pitching — Setup Guide
## Get this live in about 20 minutes. Every step is written out clearly.

---

## WHAT YOU NEED
- A computer (Mac, Windows, or Chromebook)
- An email address
- About 20 minutes

---

## STEP 1 — Create your free database (Supabase)
*This stores all the bookings permanently.*

1. Go to **supabase.com** and click "Start your project"
2. Sign up with your email (it's free)
3. Click "New project"
4. Fill in:
   - **Name:** thadpitching (or anything you like)
   - **Database Password:** make something strong, save it somewhere
   - **Region:** pick the one closest to you (US East or US West)
5. Click "Create new project" — wait about 2 minutes for it to set up
6. Once it loads, click **"SQL Editor"** in the left sidebar
7. Click **"New query"**
8. Open the file **database-setup.sql** from this folder and copy ALL of it
9. Paste it into the SQL Editor and click **"Run"**
10. You should see "Success. No rows returned" — that means it worked

**Now grab your keys:**
1. In the left sidebar click **"Project Settings"** (gear icon)
2. Click **"API"**
3. You'll see two things — copy them and save them:
   - **Project URL** — looks like `https://abcdefgh.supabase.co`
   - **anon public key** — a long string starting with `eyJ...`

---

## STEP 2 — Put your keys into the website file

1. Open the file **index.html** in a text editor
   - On Windows: right-click → Open with → Notepad
   - On Mac: right-click → Open with → TextEdit
2. Find this line near the top of the file:
   ```
   const SUPABASE_URL = 'YOUR_SUPABASE_URL';
   const SUPABASE_KEY = 'YOUR_SUPABASE_ANON_KEY';
   ```
3. Replace `YOUR_SUPABASE_URL` with your Project URL
4. Replace `YOUR_SUPABASE_ANON_KEY` with your anon public key
5. While you're here, change the admin password on this line:
   ```
   const ADMIN_PW = 'thad2024';
   ```
   Replace `thad2024` with whatever password Thad wants to use
6. Save the file

---

## STEP 3 — Deploy to the internet (Vercel)
*This puts it online so anyone can visit it.*

1. Go to **github.com** and create a free account
2. Click the **+** icon → "New repository"
3. Name it: `thadpitching`
4. Set it to **Public**, click "Create repository"
5. You'll see a page — click "uploading an existing file"
6. Drag ALL files from this folder into the upload area:
   - index.html
   - manifest.json
   - sw.js
   - (you can skip database-setup.sql and this guide)
7. Click "Commit changes"

**Now deploy:**
1. Go to **vercel.com** and click "Sign up"
2. Choose "Continue with GitHub" and connect your GitHub account
3. Click "Add New Project"
4. Find `thadpitching` in the list and click "Import"
5. Leave everything as default and click **"Deploy"**
6. Wait about 1 minute
7. Vercel gives you a link like `thadpitching.vercel.app` — **that's your live website!**

---

## STEP 4 — (Optional) Get a custom domain
*Skip this if you're happy with the free .vercel.app link.*

1. Go to **namecheap.com**
2. Search for `thadyoungpitching.com` (or similar)
3. If available, buy it (~$12/year)
4. In Vercel → your project → Settings → Domains
5. Type in your domain and follow the instructions to connect it

---

## STEP 5 — Add app icons (so it looks good on phones)
1. Create two square images with a baseball or "TY" on them:
   - One 192×192 pixels — save as `icon-192.png`
   - One 512×512 pixels — save as `icon-512.png`
2. Create a folder called `icons` in your GitHub repository
3. Upload both images into that folder
4. Vercel will automatically redeploy

*You can use Canva.com for free to make the icons.*

---

## STEP 6 — Share it!

Send players this text:
> "Book your pitching lesson at [your-link.vercel.app]
> On your phone: tap Share → Add to Home Screen to get the app"

---

## HOW THAD USES IT

1. Open the website on his phone
2. Tap "Admin" tab
3. Enter his password
4. See today's count, this week's players, all upcoming bookings
5. Tap any day on the calendar to see the full roster with names and phone numbers
6. Post a message to players from the "Message players" section

---

## THINGS TO KNOW

- **It's free forever** as long as you stay under 50,000 bookings (Supabase free tier)
- **Bookings are real and permanent** — stored in the database, not the browser
- **Real-time** — when someone books, it updates live on all devices
- **Works on any phone** — iPhone, Android, doesn't matter
- **Add to Home Screen** — players can install it like an app for free
- **No monthly fees** — Supabase is free, Vercel is free

---

## IF SOMETHING GOES WRONG

- Website won't load → Check your Supabase URL and key in index.html
- Bookings not saving → Run the SQL from database-setup.sql again in Supabase
- Can't log in as admin → Check the password you set in index.html
- Need help → The Vercel and Supabase docs are excellent and have live chat support

---

*Built for Thad Young Pitching. Good luck this season.*
