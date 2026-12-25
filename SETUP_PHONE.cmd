@echo off
title Setup REX Phone Version (Cloudflare)
cd /d "%~dp0"
set "NODE=%LOCALAPPDATA%\Programs\nodejs"
set "PATH=%NODE%;%PATH%"
where node >nul 2>nul || (echo Node.js not found in %NODE% or PATH. & pause & exit /b 1)
echo.
echo === REX Phone Setup (Free Cloudflare Workers + D1) ===
echo Step 1: Log in to your free Cloudflare account in the browser...
call npx --yes wrangler login || goto fail
echo.
echo Step 2: Create the D1 database named "rex"...
echo Copy the database_id printed below and paste it into wrangler.toml (database_id = "...").
call npx --yes wrangler d1 create rex || goto fail
echo.
notepad "%~dp0wrangler.toml"
echo Save and close wrangler.toml after pasting database_id, then press any key...
pause >nul
echo.
echo Step 3: Initialize database schema and deploy...
call npx --yes wrangler d1 execute rex --remote --file schema.sql || goto fail
call npx --yes wrangler deploy || goto fail
echo.
echo === Almost Done! ===
echo Copy the deployed URL shown above into REX:
echo   Settings ^> Connections ^> Phone
echo REX will show PC_HASH and PHONE_HASH values and a QR code.
echo Then run these two commands in this folder (D:\REX\cloud):
echo   npx wrangler secret put PC_HASH
echo   npx wrangler secret put PHONE_HASH
echo Finally scan the QR code with your phone and tap "Add to Home screen".
echo.
pause
exit /b 0
:fail
echo.
echo Setup stopped. Check the message above.
pause
exit /b 1
