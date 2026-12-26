# Sintapp (by LCM)
1. Upload everything in this folder to a new GitHub repo (branch main), including .github.
2. Settings > Pages > Source: GitHub Actions. Then Actions > run the workflow.
3. APK: open the finished run > Artifacts > Sintapp-APK (debug build, for testing and sharing).
4. iPhone: open the Pages link in Safari > Share > Add to Home Screen.
5. News: edit www/announcements.json. For the APK, set NEWS_URL in www/config.js to https://USER.github.io/REPO/announcements.json
6. Professor finder: create a Supabase project, turn OFF new sign-ups, run supabase.sql, fill in www/config.js.
Get professors' consent and PUP's approval before a campus-wide launch (Data Privacy Act).
