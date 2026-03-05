---
title: "Kako sam izgradio news.gorancudina.com"
description: "Kratki pregled arhitekture i tehnologijskog stacka iza news monitora kojeg koristim za praćenje vijesti."
pubDate: 2026-03-01
tags: ["projekt", "python", "web", "devops"]
draft: false
---

# Kako sam izgradio news.gorancudina.com

News monitor je jedan od prvih projekata koji sam objavio na internetu. Radi se o aplikaciji koja agregira vijesti iz različitih izvora i prikazuje ih na jednom mjestu.

## Tehnologije

- **Python** — backend logika i scraping
- **Nginx** — reverse proxy i serving statičkih fajlova
- **Cloudflare Tunnel** — sigurno izlaganje bez otvorenih portova

## Kako radi

Aplikacija periodički dohvaća vijesti s odabranih izvora, parsira ih i sprema lokalno. Frontend prikazuje agregirani feed u čitljivom formatu.

Više detalja o implementaciji planiram napisati u posebnom postu.
