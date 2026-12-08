# Structure Scanner V6 — Confluence, Replay & Risk Controls

## Installation
1. Download and extract the ZIP.
2. Upload all files and the `icons` folder to the root of the existing GitHub repository, replacing V5.
3. Keep GitHub Pages configured for `main` / root.
4. Open the Pages URL in Chrome. Refresh the page; if the old PWA remains cached, close it and reopen or clear the site's cached data before reinstalling.

## V6 additions

### 1. Transparent confluence score
Qualifying BUY/SELL signals receive a 0–100 confluence score composed of:
- Origin polarity: 25 points
- Master timeframe alignment: 20
- Controller timeframe alignment: 20
- Trend estimate alignment: 15
- Tested structural level: 10
- Reward/risk of at least 2.0: 10

Labels: High Confluence (85+), Moderate Confluence (70–84), Lower Confluence (below 70). This is a rule-alignment score, NOT a win probability, calibrated confidence, or forecast of success. The score does not replace the signal's hard filters.

### 2. Historical chart replay
- After a backtest, use the replay slider or previous/next candle controls.
- The chart displays only candles up to the selected point in time.
- Entry markers appear only after their signal candle; W/L exit markers appear only after the historical exit candle.
- Replay does not expose future candles or future exit markers.

### 3. Chronological holdout validation
- Completed trades are split chronologically: first 70% for the training segment and latest 30% for holdout.
- Train and holdout results show net P/L, win rate and profit factor.
- LONG and SHORT results are broken out separately.
- This is a simple out-of-sample split, not a rolling walk-forward optimizer. The app does not optimize settings using training data; users should avoid repeatedly changing rules based on holdout results.

### 4. Paper-trade risk guard
- Set a maximum planned risk percentage per trade (0.1–5%, default 1%).
- Position notional is capped using demo balance × risk percentage ÷ distance from entry to stop.
- A requested trade can be reduced to fit the risk cap. A trade is rejected if the capped notional would fall below the $10 minimum.
- Limit concurrent open positions (1, 3, 5 or 10).
- Planned risk is an estimate at the stop price, not a guaranteed maximum. Gaps, slippage, fees, leverage and model limitations can produce larger losses.
- This applies to local paper positions only; no exchange orders are placed.

### 5. Trade review
- Backtest trade list includes the signal's confluence score.
- Backtest CSV export includes confidence score.
- Existing V5 chart, demo wallet, paper positions, win/loss tracking and historical backtesting remain.

## Retained V5/V4 features
- Responsive candlestick chart with BUY/SELL entries and W/L exits.
- $10,000 local demo wallet and $10 minimum paper trade.
- Watchlist, eight timeframes, structural map, Hold/Break/Origin approximations, Master/Controller alignment.
- Historical Binance Spot klines, configurable period, timeframe, capital, notional, fees, slippage and minimum reward/risk.
- Win rate, profit factor, net P/L, expectancy, drawdown, equity curve and CSV export.

## Methodology and limitations
This is an independent software approximation of publicly described Chart Raiders concepts, not an official implementation. Swing windows, level tolerance, Hold/Break/Origin detection, trendline logic, Master/Controller selection, entry/exit logic and signal filters are engineering assumptions. Subjective concepts such as RATs, complete Combo-Level chains, all nested structures, discretionary offsetting and full Comparative Analysis are not fully automated.

Historical data uses Binance public Spot klines, not Bybit Futures. Backtests test one selected symbol at a time and are capped at 10,000 base candles. Signals are evaluated after a candle closes and entered at the next candle open. Fees and slippage are modeled per side. Funding, variable spread, liquidity, market impact, mark/index prices, liquidation, partial fills and exchange-specific execution are not modeled. If stop and target are both touched within one candle, stop-first is assumed because OHLC candles do not reveal intrabar order. A remaining open trade is marked to the final close.

The holdout is based on completed trades, so small samples can be misleading. A strong score, high historical win rate or profitable holdout does not guarantee future results. Validate across multiple symbols and timeframes, include realistic costs, and use additional unseen periods. Do not interpret the confluence score as probability. Paper trading is not connected to an exchange and does not place real-money orders.

## V6.1 startup repair
- Fixed the Reset demo wallet handler so it no longer captures the following application code in its callback.
- Removed the accidentally duplicated nested backtest/replay block.
- Added recovery when browser localStorage contains invalid or incompatible saved JSON.
- Bumped the service-worker cache name so browsers can fetch the repaired app files.
