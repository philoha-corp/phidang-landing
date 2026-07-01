# phidang-landing

Company landing page for **Philoha Corp** at the root domain `https://phidang.dev`.

## Why this exists

The root domain `phidang.dev` returned **HTTP 503** (no app bound to it),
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
- **How (deploy)**: **Cloudflare Pages** — `public/` is uploaded as-is (buildless).

## Deploy (Cloudflare Pages)

Hosted on **Cloudflare Pages**, project `phidang-landing`, in the
`Phidndev@gmail.com` Cloudflare account. Config lives in [`wrangler.jsonc`](wrangler.jsonc).

```sh
# One-time: create the project (already done)
npx wrangler pages project create phidang-landing --production-branch main

# Deploy the current public/ folder
npx wrangler pages deploy public --project-name phidang-landing --branch main
```

Each deploy prints a unique preview URL and updates the production alias
`https://phidang-landing.pages.dev`.

### Custom domains + DNS

`phidang.dev` and `www.phidang.dev` are attached to the Pages project as custom
domains. DNS (in the same Cloudflare zone) points both at the project via **proxied
CNAMEs** (apex uses CNAME flattening):

| Name | Type | Content | Proxy |
| --- | --- | --- | --- |
| `phidang.dev` | CNAME | `phidang-landing.pages.dev` | Proxied |
| `www.phidang.dev` | CNAME | `phidang-landing.pages.dev` | Proxied |

The `*.phidang.dev` wildcard and other subdomains (e.g. `habit.phidang.dev`) are
unaffected. After deploy, `curl -I https://phidang.dev` returns `200` with
`server: cloudflare`.

## Edit content

Everything is in `public/index.html` (inline CSS). Update copy, the product card,
and the footer links there, then redeploy with the `wrangler pages deploy` command above.
