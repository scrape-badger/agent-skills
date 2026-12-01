---
name: scrapebadger
description: "Get live, structured JSON from 50+ sites (Google, Twitter/X, Amazon, TikTok, Instagram, YouTube, Reddit, LinkedIn, marketplaces, real estate) and any web page that blocks bots, through the ScrapeBadger API, MCP server or CLI. Use whenever a task needs third-party web data that a direct fetch or a general web search cannot reach reliably: profiles, posts, reviews, search results, prices, listings, transcripts, or a page behind a bot challenge."
license: MIT
metadata:
  homepage: https://scrapebadger.com
  docs: https://docs.scrapebadger.com
---

# ScrapeBadger

ScrapeBadger is a web scraping API. One API key and one credit balance cover every API. Results are structured JSON.

## Pick an interface

- **MCP** (Claude, Cursor, Codex, ChatGPT): `https://mcp.scrapebadger.com/mcp`. Use `search_endpoints` to find an endpoint, `describe_endpoint` for its parameters, response shape and cost, `call_endpoint` to run it, and `call_endpoints` for up to 50 calls at once.
- **CLI**: `uv tool install scrapebadger-cli`, then `scrapebadger init`. Run `scrapebadger --help` for commands.
- **REST**: `https://scrapebadger.com/v1/<api>/...` with the header `X-API-Key`. The OpenAPI document is at https://scrapebadger.com/v1/openapi.json.
- **SDKs**: `pip install scrapebadger` or `npm install scrapebadger`, plus 10 more languages (https://scrapebadger.com/sdks).

## Find the endpoint

Ask in plain language: `POST https://scrapebadger.com/ask` with `{"query": {"text": "amazon product reviews"}}`. Or read https://scrapebadger.com/llms-full.txt, which lists every endpoint with its purpose.

Focused skills: `scrapebadger-web-scraping` (any URL), `scrapebadger-search` (search engines), `scrapebadger-social` (social media), `scrapebadger-ecommerce` (products and prices), `scrapebadger-ai-visibility` (what ChatGPT and Perplexity answer).

## Before you call

- Credentials: `SCRAPEBADGER_API_KEY` in the environment, the hosted MCP server's OAuth session, or a key from https://scrapebadger.com/auth.md (an agent can mint a free trial key itself).
- Exact parameters and the response shape of any endpoint: MCP `describe_endpoint(name)`, or https://scrapebadger.com/v1/openapi.json.
- Price a call first, free: `POST https://scrapebadger.com/v1/quote` with `{"method", "path", "params"}`.
- Failed, blocked and empty results are not billed. Long calls: send `Prefer: respond-async` and poll `GET /v1/requests/{request_id}`; never resend the original call.
- Over the account's max concurrency you get `429` with `Retry-After`: wait and retry. It is not billed.

## Keep results small

Every read endpoint takes `_fields=a,b` (keys kept on each list item), `_max_items=N` and `_jq=<expr>`. Over MCP, pass `fields`, `max_items` and `jq` to `call_endpoint`. Trimming never changes the price.

## Rules

Only collect publicly available data, and follow the Terms (https://scrapebadger.com/legal/terms) and Acceptable Use Policy (https://scrapebadger.com/legal/acceptable-use).
