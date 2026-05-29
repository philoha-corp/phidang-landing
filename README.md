# phidang-landing

Company landing page for **Philoha Corp** at the root domain `https://phidang.dev`.

## Why this exists

The root domain `phidang.dev` returned **HTTP 503** (no app bound to it in Coolify),
while the flagship product **The Magic Habit** runs at `habit.phidang.dev`. The
[Cloudflare for Startups](https://www.cloudflare.com/startups/) application requires a
*live, publicly accessible company website with the software product*. This landing
fixes the 503 and gives the reviewer a coherent company page that links to the live app.

Full plan and decisions: [`docs/cloudflare-startups-plan.md`](docs/cloudflare-startups-plan.md).

## What / How

- **What**: a single static page (`public/index.html`), self-contained, no build step.
  Dark theme, hero, product card for The Magic Habit, engineering blurb, contact footer.
- **How (local preview)**:
  ```sh
  cd public && python3 -m http.server 8080   # then open http://localhost:8080
  ```
- **How (deploy)**: containerized via `Dockerfile` (nginx:alpine serving `public/`).

## Deploy (Coolify)

Infra is self-hosted on **Coolify** (`coolify.phidang.dev`, project `phidndev`,
server `localhost`). Same pattern as the other `*.phidang.dev` apps.

1. Push this folder to a git repo (e.g. `philoha-corp/phidang-landing`).
2. In Coolify → project `phidndev` → **New Resource → Application** from that repo.
3. Build pack: **Dockerfile**. Port: `80`.
4. Domain: `https://phidang.dev` (add `https://www.phidang.dev` as alias if desired).
5. Deploy. Coolify issues the TLS cert; Cloudflare proxies DNS (so responses show
   `server: cloudflare`).

After deploy, `curl -I https://phidang.dev` should return `200` (was `503`).

## Edit content

Everything is in `public/index.html` (inline CSS). Update copy, the product card,
and the footer links there.
