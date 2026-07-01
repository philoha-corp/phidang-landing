# Cloudflare for Startups — application plan

Working doc for applying **Philoha Corp** to
[Cloudflare for Startups](https://www.cloudflare.com/startups/). Captures eligibility,
current state, decisions, and the remaining steps. Discussed 2026-05-29.

## 1. Program eligibility (verified)

The "$350k" headline is the **top tier** and needs $5M+ raised **and** an affiliated
partner referral. Bootstrapped → realistic target is **Tier 3 = $10k credits**.

All required criteria (must pass every one):

| Requirement | Notes |
| --- | --- |
| Founded within last 10 years (2016–2026) | OK — confirm the real founding year |
| Funded up to Series B / bootstrapped | OK (Tier 3, self-funded < $1M) |
| Building a technology product, in active dev | OK — The Magic Habit |
| Valid, publicly accessible website **with the live product** | The fix this landing provides |
| Active on LinkedIn / X / GitHub | OK — `github.com/philoha-corp` + LinkedIn |
| First-time applicant | OK |
| For-profit + **business email matching the domain** (no Gmail) | Use `founder@phidang.dev` |

Core security/networking (DDoS, WAF, CDN, DNS) is free regardless of tier.

## 2. Current state (as of 2026-05-29)

| Item | Status |
| --- | --- |
| Live software product | ✅ **The Magic Habit** @ `habit.phidang.dev` (HTTP 200, on Coolify, DNS proxied by Cloudflare) |
| Domain | ✅ `phidang.dev` (DNS on Cloudflare) |
| Company website (root `phidang.dev`) | ⚠️ was **503** (no app bound) → fixed by `phidang-landing` |
| Business email | ✅ decided: `founder@phidang.dev` (set up via Cloudflare Email Routing, forward to Gmail) |
| GitHub / LinkedIn | ✅ exists |

### Infra (Coolify)

- Coolify v4.0.0 at `coolify.phidang.dev`, team "Root Team", project **`phidndev`**
  (uuid `yksk8wgcwks4kcos0wkgs4gs`), single server `localhost` (`host.docker.internal`).
- Apps: The Magic Habit (`habit.phidang.dev`), FB AIO (`fbaio.phidang.dev`, static),
  magic-background (`magic-background.phidang.dev`, nixpacks), dangnhatphi blog (no domain).
- No app was bound to the root `phidang.dev` → cause of the 503.
- Coolify MCP added locally and verified working (`@masonator/coolify-mcp`).

## 3. Decisions made

- **Flagship for the application**: The Magic Habit (already live; strongest "real,
  usable product" signal). Other repos stay secondary.
- **Domain**: `phidang.dev` (already owned). Company name on the form stays `Philoha
  Corp`; the landing explicitly ties them together ("Built by Phi Dang", product = The
  Magic Habit) so the reviewer sees a coherent story despite the name vs domain delta.
- **Email**: `founder@phidang.dev`.
- **Deploy target for landing**: **Cloudflare Pages** (project `phidang-landing`).
  Superseded the original Coolify/Dockerfile plan — Pages keeps the static landing on
  Cloudflare's own edge and dogfoods the platform for the Startups application. Apex +
  `www` point at the project via proxied CNAMEs; see project README.

## 4. Remaining steps

1. **Email** — Cloudflare Dashboard → `phidang.dev` → Email → Email Routing → create
   `founder@phidang.dev` forwarding to the personal Gmail. (Dashboard task.)
2. **Deploy landing** — ✅ done. Deployed to **Cloudflare Pages** (`phidang-landing`),
   apex + `www` attached as custom domains via proxied CNAMEs. `curl -I https://phidang.dev`
   → `200` (`server: cloudflare`). See project README for redeploy steps.
3. **Coherence polish** — keep GitHub org `philoha-corp` public; pin the Magic Habit repo.
4. **Apply** — fill the form (values below). Reviews typically complete < 48h.
5. **After approval** — spend credits on D1 / R2 / Workers AI / Pages for The Magic
   Habit and other projects.

## 5. Form values (the apply modal)

| Field | Value |
| --- | --- |
| Company name | `Philoha Corp` |
| Website | `https://phidang.dev` (after landing is live; fallback `https://habit.phidang.dev`) |
| Founded year | **real founding year**, 2016–2026 (TODO: confirm) |
| Country / City | optional — fill if convenient |
| Email (later step) | `founder@phidang.dev` |
| Description | Emphasize: building web products, self-hosted today, planning to use Cloudflare Pages/Workers + D1/R2/Workers AI |

### Open TODO

- [ ] Confirm the real **founding year** for Philoha Corp before submitting.
