---
name: scrapebadger-search
description: "Get search engine results as JSON through ScrapeBadger: Google (web, Light, Maps places and reviews, News, Trends, Shopping, Jobs, Hotels, AI Overviews and AI Mode), Bing, Yahoo, Brave, DuckDuckGo, Yandex, Baidu and Naver, by country and language. Use for SERP tracking, SEO research, local lead generation and any task that needs real search results instead of a summary."
license: MIT
metadata:
  homepage: https://scrapebadger.com
  docs: https://docs.scrapebadger.com
---

# Search engine results with ScrapeBadger

## Endpoints

- `GET /v1/google/search?q=...&gl=us&hl=en`: the full Google results page: organic results, ads, AI Overview, People also ask, local pack and more.
- `GET /v1/google/light/search?q=...`: organic results only, at half the price. Use it when you only need links.
- `GET /v1/google/maps/search?q=coffee+shops+in+austin`, then `GET /v1/google/maps/reviews?data_id=...&sort_by=newestFirst`: places and their reviews.
- `GET /v1/google/news/search`, `/v1/google/trends/interest`, `/v1/google/shopping/search`, `/v1/google/jobs/search`: run `describe_endpoint` for parameters.
- `GET /v1/bing/search?query=...&market=en-US`, plus Yahoo, Brave, DuckDuckGo, Yandex, Baidu and Naver under `/v1/<engine>/`.

## Tips

- `gl` (country) and `hl` (language) change the results a lot. Set them to where the user's audience is.
- Paginate with `start` (Google) or `offset` (Bing) instead of asking for very large pages.
- Trim with `_fields=title,link,snippet` when you only need links.

## Before you call

- Credentials: `SCRAPEBADGER_API_KEY` in the environment, the hosted MCP server's OAuth session, or a key from https://scrapebadger.com/auth.md (an agent can mint a free trial key itself).
- Exact parameters and the response shape of any endpoint: MCP `describe_endpoint(name)`, or https://scrapebadger.com/v1/openapi.json.
- Price a call first, free: `POST https://scrapebadger.com/v1/quote` with `{"method", "path", "params"}`.
- Failed, blocked and empty results are not billed. Long calls: send `Prefer: respond-async` and poll `GET /v1/requests/{request_id}`; never resend the original call.
- Over the account's max concurrency you get `429` with `Retry-After`: wait and retry. It is not billed.
