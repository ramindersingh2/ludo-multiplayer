# Ludo Multiplayer

Production-grade real-time multiplayer Ludo game. Cross-platform iOS, Android, and web from a single codebase.

**Stack:** Go · React Native (Expo) · PostgreSQL · Docker · Fly.io

---

## Architecture

```
React Native App (iOS / Android / Web)
         │  WebSocket
         ▼
   Go Game Server  ──── PostgreSQL
   (Fly.io)
```

Server-authoritative: all game logic runs on the server. Clients send inputs, server validates and broadcasts state.

---

## Prerequisites

| Tool | Version | Install |
|---|---|---|
| Go | 1.22+ | https://go.dev/dl |
| Docker Desktop | latest | https://www.docker.com/products/docker-desktop |
| Node.js | 18+ | https://nodejs.org |
| Fly CLI | latest | `brew install flyctl` |

---

## Local Setup

```bash
# 1. Clone
git clone git@github.com:ramindersingh2/ludo-multiplayer.git
cd ludo-multiplayer

# 2. Install dependencies
go mod download

# 3. Run the server
go run cmd/server/main.go
# Server starts at http://localhost:8080
```

**Verify it works:**

```bash
curl http://localhost:8080/health
# {"status":"ok","version":"0.1.0"}

curl -X POST http://localhost:8080/api/hello \
  -H "Content-Type: application/json" \
  -d '{"name":"World"}'
# {"message":"Hello, World!"}
```

---

## Run via Docker

```bash
docker build -t ludo-server .
docker run -p 8080:8080 ludo-server
```

---

## Project Structure

```
├── cmd/server/main.go          # Entry point
├── internal/handler/           # HTTP + WebSocket handlers
├── Dockerfile                  # Multi-stage build (~14MB image)
└── fly.toml                    # Fly.io config
```

---

## Roadmap

| Phase | Description | Status |
|---|---|---|
| 0 | Architecture & decisions | ✅ Done |
| 1 | Hello World — full deploy pipeline | 🔄 In Progress |
| 2 | PostgreSQL integration | ⬜ Planned |
| 3 | Game rules engine (pure Go) | ⬜ Planned |
| 4 | WebSocket multiplayer rooms | ⬜ Planned |
| 5 | React Native game board UI | ⬜ Planned |
| 6 | Auth + matchmaking | ⬜ Planned |
| 7 | App Store + Google Play | ⬜ Planned |

---

## Contributing

```bash
# Branch naming
git checkout -b feat/your-feature
git checkout -b fix/your-fix

# Commit style (conventional commits)
git commit -m "feat(game-engine): add token capture logic"
git commit -m "fix(ws): handle player disconnect gracefully"
```

- Never push directly to `main`
- Open a PR for every change
- Write tests for any game logic

---

## License

MIT
