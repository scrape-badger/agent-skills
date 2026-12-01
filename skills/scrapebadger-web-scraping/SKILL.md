---
name: scrapebadger-web-scraping
description: "Fetch any public web page through ScrapeBadger as clean markdown, text, HTML, a screenshot, or fields extracted with CSS/XPath or AI, with JavaScript rendering, proxies and anti-bot handling (Cloudflare, DataDome, Akamai, PerimeterX). Use when a direct fetch returns a bot challenge, a login wall or empty HTML, or when you need structured fields from an arbitrary site."
license: MIT
metadata:
  homepage: https://scrapebadger.com
  docs: https://docs.scrapebadger.com
---

# Scrape any web page with ScrapeBadger

## Endpoints

- `POST /v1/web/scrape`: fetch a URL. Send `{"url": "...", "format": "markdown"}` for clean text an LLM can read. `format` can also be `html` or `text`. Add `"render_js": true` for pages built in JavaScript, and `proxy_tier` (`premium`, `ultra`) for hard sites.
- `POST /v1/web/extract`: get structured fields. Send `{"url", "extract_rules"}` with CSS/XPath selectors, or `{"url", "ai_query": "product name and price"}` to have AI pick the fields. Optional: `render_js`, `wait_for`, `country`.
- `POST /v1/web/screenshot`: a PNG of the page.
- `POST /v1/web/detect`: which anti-bot or CAPTCHA system protects a site (1 credit). Use it before a large job.

Over MCP the tools are `web_scrape`, `web_extract_data`, `web_screenshot` and `web_detect_protection`. Run `describe_endpoint` for the full parameter list.

## How to use it well

1. Prefer a dedicated API when the site has one: Amazon, Google, Twitter/X and the others return clean JSON with a stable schema. Run `search_endpoints` first.
2. Ask for `markdown`, not HTML, unless you need the markup. It is a fraction of the tokens.
3. A protected site can take longer. Send `Prefer: respond-async` and poll `GET /v1/requests/{request_id}`.

## Before you call

- Credentials: `SCRAPEBADGER_API_KEY` in the environment, the hosted MCP server's OAuth session, or a key from https://scrapebadger.com/auth.md (an agent can mint a free trial key itself).
- Exact parameters and the response shape of any endpoint: MCP `describe_endpoint(name)`, or https://scrapebadger.com/v1/openapi.json.
- Price a call first, free: `POST https://scrapebadger.com/v1/quote` with `{"method", "path", "params"}`.
- Failed, blocked and empty results are not billed. Long calls: send `Prefer: respond-async` and poll `GET /v1/requests/{request_id}`; never resend the original call.
- Over the account's max concurrency you get `429` with `Retry-After`: wait and retry. It is not billed.
