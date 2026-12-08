# Structure Scanner v2 — Demo Balance & Paper Trade Tracker

- Starts with a virtual demo wallet of $10,000 USDT.
- Minimum simulated trade notional: $10 USDT.
- Entered trade size is notional exposure. Estimated margin used = notional / selected leverage.
- Available demo balance = realized wallet balance minus margin reserved for open paper positions.
- Estimated P/L = percentage price movement × notional exposure. Closing a position updates demo wallet balance.
- Win rate, wins/losses/break-even, timeframe breakdown and CSV export.
- Data is stored locally in this browser/device.

IMPORTANT: Paper trading only. It does not connect to Bybit or execute exchange orders. Public Binance spot prices are used as a proxy for monitoring and can differ from Bybit Futures mark/last prices. Monitoring occurs while the app is open/active, not 24/7. P/L excludes fees, funding, slippage and liquidation effects. This is a learning/testing tool, not evidence of profitability.

Upload all files and the `icons` folder to the repository root, replacing existing files. Keep GitHub Pages on `main` / root.
