# Structure Scanner V7 setup

## 1. Create the cloud table
Open Supabase Dashboard → SQL Editor → New query. Paste the complete contents of `supabase_v7.sql` and run it. The table uses Row Level Security and each signed-in user can access only their own row.

## 2. Upload the project
Upload all files and the `icons` folder to the root of your GitHub Pages repository, replacing the previous V6 files. Commit to `main`.

## 3. Sign in to cloud sync
Open the deployed site in a normal browser. In **V7 Cloud account**, create an account using your email and a strong password. If email confirmation is enabled, confirm the email, then sign in.

## Important migration note
The first cloud sign-in loads the cloud row if one exists. If none exists, the current browser's local state is uploaded as the initial cloud state. This preserves this browser's existing V6 paper trades. If you have important data in a different browser/device, export its trade CSV before migrating; do not let a blank cloud account overwrite the only copy.

## Security
The publishable key is designed for browser use. Do not add a Supabase service-role/secret key to this repository. The SQL enables RLS and restricts account rows to `auth.uid()`. Keep email/password private.

## Current scope
This release adds authenticated cloud snapshot persistence for the demo account. It does not run trades while the browser is closed: market monitoring still requires the page to be open. It is paper trading only; no exchange order API is connected. Real-money execution must be separately designed, audited, and explicitly enabled.
