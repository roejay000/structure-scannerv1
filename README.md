# Structure Scanner PWA

Phone-first installable Android web app prototype.

## Included
- Installable PWA manifest + offline app shell
- Binance public spot market data; no API key or exchange login
- CoinGecko top-market-cap list attempt with fallback symbols
- Timeframes: 1W, 1D, 4H, 1H, 15M, 5M, 3M, 1M
- Completed-candle scanning, chart, structure references and BUY/SELL/HOLD display
- No trade execution

## Important
This is an experimental first build, not a validated or complete implementation of the full structural trading methodology. Swing, Hold-reference, Break-candidate and Origin-candidate rules are approximations. Ladder/deladdering, nested ranges, Master/Controller, RAT and backside microstructure are not yet implemented accurately. The current signal logic is not proven profitable. Use HOLD / paper trading until rules are validated with annotated charts and backtests including fees and slippage.

## Deploy so Android can install it
A PWA needs HTTPS. Upload the contents of this folder to a GitHub repository, then go to repository Settings -> Pages -> deploy from the main branch and root folder. Open the resulting HTTPS site in Chrome on Android, tap the three-dot menu, then choose Install app or Add to Home screen. Alternatively deploy this folder as a static site on Netlify or Cloudflare Pages.

Do not open index.html as a local file; service workers require HTTPS or localhost.

## Local preview
Run `python -m http.server 8000` in this folder and open `http://localhost:8000`.
