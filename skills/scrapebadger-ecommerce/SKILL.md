---
name: scrapebadger-ecommerce
description: "Get product, price, offer, seller and review data as JSON through ScrapeBadger from Amazon (20 marketplaces), eBay (active and sold listings), Walmart, Etsy, AliExpress, Target, Best Buy, ASOS, Vinted, Depop, Wallapop, Gumtree, Leboncoin and Google Shopping. Use for price tracking, competitor research, product catalog building and review analysis."
license: MIT
metadata:
  homepage: https://scrapebadger.com
  docs: https://docs.scrapebadger.com
---

# E-commerce data with ScrapeBadger

## Endpoints

- **Amazon:** `GET /v1/amazon/search?query=...&domain=com`, then `GET /v1/amazon/products/{asin}`, `/offers` and `/reviews`. Bestsellers, deals and sellers are available too.
- **eBay:** `GET /v1/ebay/search?query=...&domain=com` for active listings. `describe_endpoint("ebay_get_completed")` covers sold listings.
- **Walmart:** `GET /v1/walmart/search?query=...`, product detail and reviews.
- **Marketplaces:** Etsy, AliExpress, Target, Best Buy, ASOS, Vinted, Depop, Wallapop, Gumtree and Leboncoin follow the same pattern under `/v1/<site>/search` and product detail.

## Tips

- Set the marketplace (`domain`) and, for Amazon, `zip`: prices and availability depend on them.
- For a price tracker, call product detail on a schedule instead of searching again.
- Keep results small: `_fields=title,price,link` on search results.

## Before you call

- Credentials: `SCRAPEBADGER_API_KEY` in the environment, the hosted MCP server's OAuth session, or a key from https://scrapebadger.com/auth.md (an agent can mint a free trial key itself).
- Exact parameters and the response shape of any endpoint: MCP `describe_endpoint(name)`, or https://scrapebadger.com/v1/openapi.json.
- Price a call first, free: `POST https://scrapebadger.com/v1/quote` with `{"method", "path", "params"}`.
- Failed, blocked and empty results are not billed. Long calls: send `Prefer: respond-async` and poll `GET /v1/requests/{request_id}`; never resend the original call.
- Over the account's max concurrency you get `429` with `Retry-After`: wait and retry. It is not billed.
