# Stock Market Order Engine

A resume-ready trading simulator with a C++20 order matching core and a React/Tailwind dashboard inspired by Zerodha, Upstox, Robinhood, and Binance.

## 👥 Team

| Name | GitHub | Role |
|------|--------|------|
| Yug Sardana | @Yugsardana | Team Lead, Backend Development, Matching Engine |
| Rajan | @rajank0605 | Architecture & Testing |
| Saransh | @SaranshOhri04 | UI Design & Frontend Development |

## What Is Included

- C++20 backend domain model for users, KYC, orders, trades, portfolio, wallet, loans, market data, notifications, and admin operations.
- Price-time priority matching engine using heaps / priority queues with partial fills, multiple matches, cancellation, modification, market and limit orders.
- Thread-safe services around matching, auth, market data, portfolio valuation, wallet ledger, loan processing, and notifications.
- SQLite schema and seed data for users, KYC, stocks, orders, trades, portfolios, wallets, transactions, loans, notifications, watchlists, and admins.
- React + Tailwind frontend with login/signup, KYC upload UI, dashboard, live market chart, buy/sell ticket, portfolio, orders, trade history, wallet, loans, watchlist, and admin views.
- Documentation for architecture, UML, sequence flow, ER model, API surface, DSA choices, complexity, and testing.

## Project Structure

```text
Stock-Market-Order-Engine/
  backend/
    Authentication/
    Controllers/
    Database/
    MatchingEngine/
    Models/
    Services/
    Utils/
    main.cpp
  frontend/
    src/
      components/
      data/
      pages/
  database/
  docs/
  sample-data/
  tests/
```

## Build Backend

With CMake:

```bash
cmake -S . -B build
cmake --build build
ctest --test-dir build
```

With the MSYS2 compiler available on this machine:

```powershell
$env:PATH='C:\msys64\ucrt64\bin;' + $env:PATH
g++ -std=c++20 -Wall -Wextra -Wpedantic -Ibackend backend\Models\Order.cpp backend\Models\User.cpp backend\Models\Portfolio.cpp backend\Models\Wallet.cpp backend\MatchingEngine\OrderBook.cpp backend\MatchingEngine\MatchingEngine.cpp backend\Utils\Security.cpp backend\Authentication\AuthenticationService.cpp backend\Services\PortfolioService.cpp backend\Services\WalletService.cpp backend\Services\LoanService.cpp backend\Services\NotificationService.cpp backend\Services\MarketDataService.cpp backend\Services\ExchangeSystem.cpp backend\Controllers\RestApi.cpp tests\test_matching_engine.cpp -o smoe_tests.exe
.\smoe_tests.exe
```

## Run Frontend

```bash
cd frontend
npm install
npm run dev
```

Open `http://127.0.0.1:5173`.

## Core Matching Rules

- Buy heap priority: highest price first, then earliest sequence number.
- Sell heap priority: lowest price first, then earliest sequence number.
- Matching executes while a crossing price exists.
- Execution price is the resting order price.
- Partial quantities remain in the book.
- Modified orders are requeued with a fresh sequence number.
- Cancelled and modified heap entries are lazily discarded.

## Notes

The backend is dependency-light so the matching core can compile anywhere with a C++20 compiler. The `RestApiContract` and repository interfaces define the REST/database boundary; wire them to Crow/Pistache and SQLite/MySQL for deployment. The password hashing/token utilities are suitable for local simulation only; production deployment should use Argon2id/bcrypt and signed JWTs through audited crypto libraries.
