@echo off
rem Publishes this fonts folder to GitHub Pages.
rem First move the whole "fonts" folder into your local mal-profile folder (the one that also holds the "s" folder).
cd /d "%~dp0.."
if not exist ".git" (
  echo This fonts folder is not inside your mal-profile folder yet.
  echo Move it there, then run this file again.
  pause
  exit /b 1
)
git add fonts
git commit -m "add list fonts"
git push
echo.
echo If there is no red error above, the fonts are on GitHub.
echo GitHub Pages needs about a minute. Then open this address in your browser; a file should download:
echo https://Ghoti-Naki.github.io/mal-profile/fonts/fira-700.woff2
echo.
pause
