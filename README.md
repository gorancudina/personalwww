# gorancudina.com — Personal Website

Professional personal website for Goran Ćudina, built with Astro 4 and Tailwind CSS.

**Live:** [www.gorancudina.com](https://www.gorancudina.com)

---

## Tech Stack

- **[Astro 4](https://astro.build)** — static site generator
- **[Tailwind CSS](https://tailwindcss.com)** + `@tailwindcss/typography`
- **[Formspree](https://formspree.io)** — contact form (no backend)
- **Google Fonts** — Space Grotesk + JetBrains Mono
- **Nginx** — static file serving on port 8080
- **Cloudflare Tunnel** — zero-trust HTTPS, no open ports

---

## Project Structure

```
src/
├── components/
│   ├── Navbar.astro
│   ├── Footer.astro
│   ├── Hero.astro              # Hero with background image
│   ├── About.astro             # Bio + What I Do
│   ├── Timeline.astro          # Work experience
│   ├── SkillsGrid.astro        # Skills, tools, certifications
│   ├── ClientsSection.astro    # Industries & clients
│   ├── BlogCard.astro          # Blog post preview card
│   └── ContactForm.astro       # Formspree contact form
├── content/
│   ├── config.ts               # Blog collection schema
│   └── blog/                   # Blog posts (.md files)
├── layouts/
│   ├── BaseLayout.astro        # HTML shell, meta/OG tags
│   └── BlogPostLayout.astro    # Blog post wrapper
├── pages/
│   ├── index.astro             # Homepage
│   ├── contact.astro           # Contact page
│   └── blog/
│       ├── index.astro         # Blog post list
│       └── [...slug].astro     # Dynamic post pages
└── styles/
    └── global.css              # Tailwind + Google Fonts
public/
├── favicon.svg
├── og-image.svg
├── hero-conf-v2.jpg            # Hero background image
├── hero-bg2.jpg                # Portrait photo
└── profile.jpg                 # RPA robots image
```

---

## Commands

> Requires Node 20+. Uses nvm — load it first:
> ```bash
> source ~/.nvm/nvm.sh
> ```

| Command | Action |
|---|---|
| `npm run dev` | Dev server at `localhost:4321` (hot reload) |
| `npm run build` | Build to `./dist/` |
| `npm run preview` | Preview build locally |

---

## Writing a Blog Post

Create a new `.md` file in `src/content/blog/`:

```markdown
---
title: "Post Title"
description: "Short description for preview cards and SEO."
pubDate: 2026-03-06
tags: ["automation", "rpa"]
draft: false
---

Post content in Markdown...
```

Then rebuild:

```bash
source ~/.nvm/nvm.sh && npm run build
```

The post appears at `/blog/your-filename`.

To hide a post without deleting it, set `draft: true`.

---

## Deploy

### Build & publish

```bash
source ~/.nvm/nvm.sh && npm run build
```

Nginx serves `dist/` directly — no restart needed after build.

### Zero-downtime build (no 404 during build)

```bash
source ~/.nvm/nvm.sh
npx astro build --outDir dist-new
rm -rf dist_old
mv dist dist_old
mv dist-new dist
rm -rf dist_old
```

---

## Infrastructure

### Nginx

Config: `nginx-gorancudina.conf` → `/etc/nginx/sites-available/gorancudina`

- Listens on port **8080**
- Serves `dist/` as static files
- HTML: no-cache headers
- JS/CSS/images: 1-year cache (Astro fingerprints asset filenames)
- `port_in_redirect off` + `absolute_redirect off` — prevents `:8080` leaking into redirect URLs

```bash
# Update after editing config
sudo cp nginx-gorancudina.conf /etc/nginx/sites-available/gorancudina
sudo nginx -t
sudo systemctl reload nginx
```

### Cloudflare Tunnel

Zero Trust → Networks → Tunnels → Edit → Public Hostnames:

| Subdomain | Domain | Type | URL |
|---|---|---|---|
| `www` | `gorancudina.com` | HTTP | `localhost:8080` |
| *(apex)* | `gorancudina.com` | HTTP | `localhost:8080` |

### Cloudflare Cache

After deploying new images or HTML, purge cache:
**Cloudflare → gorancudina.com → Caching → Configuration → Purge Everything**

---

## Contact Form

Uses [Formspree](https://formspree.io). Form ID is set in `src/components/ContactForm.astro`:

```js
const FORMSPREE_ID = 'xnjgalyw';
```

Submissions are delivered to `goran.cudina@gmail.com`.

---

## Customization

| File | What to update |
|---|---|
| `src/components/Hero.astro` | Tagline, bio, stats |
| `src/components/Timeline.astro` | Work history |
| `src/components/SkillsGrid.astro` | Skills, tools, certifications |
| `src/components/ClientsSection.astro` | Industries & client names |
| `src/pages/contact.astro` | Email, LinkedIn, location |
| `public/hero-conf-v2.jpg` | Hero background photo |
| `public/og-image.svg` | Social share image (replace with 1200×630 PNG) |
