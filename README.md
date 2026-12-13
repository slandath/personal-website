# Tom Slanda — Personal Website (Hugo)

Resume and professional credentials site, built with [Hugo](https://gohugo.io/)
(Go) using the [PaperMod](https://github.com/adityatelange/hugo-PaperMod) theme,
vendored in `themes/hugo-PaperMod`. Deployed to Railway as a static website.

The portfolio/projects site remains in
[slandath/slandath.github.io](https://github.com/slandath/slandath.github.io)
(Jekyll + GitHub Pages).

## Content

- The homepage (`/`) is a landing page linking to one page per resume
  section: `/certifications/`, `/work-experience/`, `/education/`, and
  `/skills/`. Certifications and work experience are rendered from
  `data/certifications.yml` and `data/jobs.yml` by per-page layouts;
  Education and Skills are prose in their content files.
- `/Resume.pdf` is served from `static/Resume.pdf` (Hugo has no PDF
  generation; the PDF is provided in the repo).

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
