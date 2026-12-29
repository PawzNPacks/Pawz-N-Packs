# Pokémon Card Vault Online

This is a phone-friendly, cloud-synced version of the Pokémon Card Vault. It uses:
- **Supabase** for sign-in, database, and private photo storage.
- **Vercel** for free static website hosting.

## Included
- Email/password account sign-up and sign-in
- Shared card inventory across devices
- Add cards manually from phone or computer
- Front/back photo upload, including phone camera capture
- Dashboard, inventory search, purchase cost and market value
- Record sales, fees, shipping, and profit
- eBay title/description helper
- JSON and CSV exports

## Important
This starter does not yet automatically identify cards from photos, fetch live market prices, or publish listings to eBay. It stores your uploaded photos in a private cloud bucket. Each single should normally be its own record with quantity 1.

## Setup (about 15–25 minutes)

### 1. Create a Supabase project
1. Go to https://supabase.com and create a free account.
2. Create a new project. Save the database password somewhere safe.
3. Wait for the project to finish provisioning.
4. Open **SQL Editor** in the Supabase dashboard.
5. Open `supabase_setup.sql` from this folder, copy all of it, paste it into SQL Editor, and click **Run**.
6. Open **Project Settings → API** (or API Keys).
7. Copy the **Project URL** and the **anon/public key**. Do not use or share the `service_role` key.

### 2. Add the Supabase settings
1. Open `config.js` in a text editor.
2. Replace `YOUR_SUPABASE_PROJECT_URL` with your Project URL.
3. Replace `YOUR_SUPABASE_ANON_PUBLIC_KEY` with the anon/public key.
4. Save the file.

These values are designed to be used in a browser. Database and storage access is protected by the Row Level Security policies in the SQL script. Never put a service_role key in the website.

### 3. Deploy to Vercel
**Easiest path: GitHub + Vercel**
1. Create a free GitHub account at https://github.com if you do not have one.
2. Create a new repository, for example `pokemon-card-vault`.
3. Upload `index.html` and `config.js` to the repository's root. You may also upload this README and SQL file.
4. Go to https://vercel.com, sign up using GitHub, and click **Add New → Project**.
5. Import the `pokemon-card-vault` repository and deploy. No build command is needed for this plain HTML app.
6. Vercel will give you a website address ending in `vercel.app`. Open that address on your phone and computer.

### 4. Test it
1. Open your new website and create an account with your email and a password.
2. If Supabase email confirmation is enabled, confirm the email before signing in. Check spam if needed.
3. Sign in on your phone and add a test card with a front and back photo.
4. Sign in on your computer with the same account. The test card and photos should appear there too.

## Phone tips
- Open the Vercel website in Safari/Chrome.
- On iPhone, use Share → Add to Home Screen.
- On Android, use the browser menu → Add to Home screen / Install app.
- When adding a card, tap the photo field and choose Camera or Photo Library.

## Troubleshooting
- **"Connect your Supabase project"**: check that `config.js` is in the same folder as `index.html`, and both values were pasted correctly.
- **Sign-up works but sign-in does not**: check your email confirmation settings and confirm the account.
- **Photo upload fails**: verify that the SQL script ran successfully and that the `card-photos` storage bucket and policies exist.
- **Duplicate Card ID**: every physical single needs a unique ID, such as `POK-0001`, `POK-0002`, etc.
- **Changes don't appear**: refresh the page and confirm both devices are signed into the same account.

## Security
Do not send anyone your Supabase service_role key, database password, or account password. If you need help configuring this, share only screenshots with those secrets hidden.
