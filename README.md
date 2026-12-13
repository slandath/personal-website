# Tom Slanda — Personal Website (Hugo)

Resume and professional credentials site, built with [Hugo](https://gohugo.io/)
(Go) using the [Notrack](https://github.com/gevhaz/hugo-theme-notrack) theme,
vendored in `themes/notrack`. Deployed to Railway as a static website.

The portfolio/projects site remains in
[slandath/slandath.github.io](https://github.com/slandath/slandath.github.io)
(Jekyll + GitHub Pages).

## Content

- Homepage (`/`) is the resume: certifications and work experience are rendered
  from `data/certifications.yml` and `data/jobs.yml`; Education and Skills live
  in `content/_index.md`.
- `/Resume.pdf` is served from `static/Resume.pdf`.

## Run locally

```bash
hugo server
```

Site: http://localhost:1313

## Build

```bash
hugo --minify
```

Output goes to `public/`.

## Deploy to Railway

```bash
railway up --website
```

The `Dockerfile` pins Hugo extended 0.172.2, builds the site to `public/`,
and Railway serves that output directory as a static Website release from
its edge CDN (Railpack has no Hugo provider, so the build is containerized).
