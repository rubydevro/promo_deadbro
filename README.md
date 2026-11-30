# promo_deadbro

A one-page promo site for DeadBro. Every call to action links to www.deadbro.com with UTM tags, so this site's visitors show up as referrals.

No database, no JavaScript, no secrets required.

## Local

Served by puma-dev at http://promo_deadbro.test (symlinked in `~/.puma-dev`).

## Deploy

Any Docker-based host works with the included `Dockerfile`.

| Env var | Required | Default | Notes |
|---|---|---|---|
| `PORT` | no | 80 | Most hosts set it; Thruster listens on it and proxies to Puma |
| `SECRET_KEY_BASE` | no | random per boot | Nothing here uses sessions |
| `FORCE_SSL` | no | off | Set `true` if the host terminates TLS and sends `X-Forwarded-Proto` |
| `DEADBRO_URL` | no | `https://www.deadbro.com` | Target of every link |

Health check: `GET /up`.
