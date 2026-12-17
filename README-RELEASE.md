# kassit-site — SEO release (based on live v2; no admin-session code; no migration)

## Files (one commit on main)
1. worker.js        (replace)  sha256 in SHA256SUMS-release.txt
2. wrangler.jsonc   (replace)  adds "assets" only; same D1/KV ids as live
3. public/Vazirmatn-{Regular,SemiBold,Bold,ExtraBold}.woff2 (add; leave public/index.html untouched)
   Source: rastikerdar/vazirmatn commit 6e553e33489a8f9dfaccc76860a2e3f3c1e66de7, v33.0.3, OFL (FONTS-OFL.txt), hashes in SHA256SUMS-fonts.txt
Do NOT touch: Builds settings, Secrets, D1, KV, DNS.

## Before the commit
- Cloudflare > Workers & Pages > kassit-site > Deployments: note the ACTIVE version (time/ID). This is the rollback target.

## After the deploy (2 minutes)
- / and /services/pcb-design open; title of pcb-design = "سفارش طراحی PCB (پی‌سی‌بی) با Altium Designer | کاسیت الکترونیک"
- /assets/fonts/vazirmatn-400-v33.woff2 -> 200 (download), /sitemap.xml -> 17 URLs
- /admin: login + logout work with your current password
- /index.html -> redirects to / ; /Vazirmatn-Regular.woff2 -> 404
- one real form with a photo (this writes to the production DB)

## Rollback
A) Fast (seconds, no build): Dashboard > Workers & Pages > kassit-site > Deployments > three dots on the PREVIOUS (active-before) version > Rollback.
   Code and its static assets are part of the version, so old code + (no local fonts) come back together.
   Roll back ONLY to the version that was active just before this deploy. An older version (before the 2026-12-14 admin password change) may restore the old password.
B) Via Git (also restores repo state): in GitHub revert the release commit (cf1e7021ce22 is the last commit before it) -> Cloudflare Build redeploys v2 automatically.
No data rollback is needed: no migration, no DB/KV schema change. Rollback does not change D1/KV data or Secrets.
Side effect right after a rollback: pages cached in a browser may ask for /assets/fonts/*.woff2 once -> 404 -> fallback font until reload.
