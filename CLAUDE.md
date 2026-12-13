# CLAUDE.md: delivery-delay compensation landing page

These rules apply to this folder only.

## Stack
- Single `index.html` + Tailwind CSS (Play CDN) + Lucide icons (CDN, pinned version).
- Hebrew, right to left (`<html lang="he" dir="rtl">`). Use logical utilities (`ms-`, `me-`, `ps-`, `pe-`, `text-start`).
- Deployed on Netlify from GitHub. Lead forms use Netlify Forms (`data-netlify="true"`).
- Never commit secrets. The `.env` files live in the parent folder and must stay out of this repo.

## Design rules

### Do
- Light, minimal, clean, modern design: shadcn aesthetic.
- Neutral palette: whites and grays (Tailwind `stone`), one subtle warm accent (`amber-700`).
- Good typography hierarchy, plenty of whitespace.
- Font: Rubik, with `Arial, sans-serif` as fallbacks. Self-hosted from `@fontsource/rubik` (woff2 in `assets/fonts/`, `@font-face` inline in `index.html`), weights 400, 500, 700 and 900, Hebrew and Latin subsets. No Google Fonts. Use only those weights: `font-normal`, `font-medium`, `font-bold`, `font-black` (no `font-semibold`, 600 is not loaded).
- Mobile responsive.
- Hero: full-bleed photo (couple on a terracotta sofa outside the construction site), real HTML text over the sky with a white veil (`.hero-fade`), lead form overlapping the bottom edge. `<picture>`: `assets/hero-800/1280/1920.webp` for desktop, `assets/hero-m-600/800.webp` portrait for phones. `fetchpriority="high"`, never lazy, and no reveal animation on hero text (it is the LCP).
- Media stays light for SEO: WebP with `srcset`/`sizes` and width/height set, images under ~100 KB each, lazy-load anything below the fold. No autoplay video in the HTML; if video is ever added, inject it after load, with a smaller mobile file and nothing under `prefers-reduced-motion`.
- Light motion: scroll reveals via IntersectionObserver, smooth transitions, subtle hover. Off under `prefers-reduced-motion`.
- Tone: trustworthy, calm, clean, not old-fashioned.

### Don't
- No bright saturated gradients or gradient text.
- No emoji icons (use Lucide icons).
- No "revolutionary", "game-changing" style marketing copy.
- No heavy shadows or busy patterns.
- No dark mode.
- No border-radius larger than `rounded-2xl`.
- No cramped spacing or tiny fonts (nothing under 14px).

## Content rules
- No invented testimonials, statistics or results. The testimonials section shows real published rulings until real customer quotes exist; keep the same card component when swapping.
- Do not promise a pricing model (no "no percentage cut"). Use "no expensive lawyers", "no endless proceedings" style claims.
- The client is never alone: the process copy says we support them through filing.
- Legal facts (verified Dec 2026): section 5א of חוק המכר (דירות). Contracts from 7.7.2022: first month is grace, then rent ×1 to end of month 4, ×1.25 months 5 to 10, ×1.5 from month 11. Contracts before: nothing if the delay is 60 days or less, otherwise from day one ×1.5 for months 1 to 8, ×1.25 after. Small-claims cap 2026: ₪39,900 (updates every January). Filing fee 1% of the claim, minimum ₪50.
- Always show "not legal advice" near estimates.
