# ScrapeBadger agent skills and plugin

Agent Skills, an Agent Plugin, and editor rules that teach AI agents to use [ScrapeBadger](https://scrapebadger.com), the web scraping API: Google and other search engines, Twitter/X, Instagram, TikTok, YouTube, Reddit, LinkedIn, Amazon, eBay and other marketplaces, real estate, AI assistant answers (ChatGPT, Perplexity, Gemini), and any URL, as structured JSON.

| Skill | Use it for |
|---|---|
| [`scrapebadger`](skills/scrapebadger/SKILL.md) | Getting started: pick MCP, CLI, SDK or REST, find endpoints, costs and limits |
| [`scrapebadger-web-scraping`](skills/scrapebadger-web-scraping/SKILL.md) | Any URL as markdown, HTML, a screenshot or extracted fields, past anti-bot walls |
| [`scrapebadger-search`](skills/scrapebadger-search/SKILL.md) | Google, Bing and other search engine results, Maps, News, Trends |
| [`scrapebadger-social`](skills/scrapebadger-social/SKILL.md) | Twitter/X, Reddit, Instagram, TikTok, YouTube, LinkedIn, Facebook |
| [`scrapebadger-ecommerce`](skills/scrapebadger-ecommerce/SKILL.md) | Amazon, eBay, Walmart and marketplace products, prices and reviews |
| [`scrapebadger-ai-visibility`](skills/scrapebadger-ai-visibility/SKILL.md) | What ChatGPT, Perplexity, Gemini and Copilot answer, and brand visibility |

## Install

- **Any agent with skills support:** `npx skills add scrape-badger/agent-skills`
- **Claude Code:** `/plugin marketplace add scrape-badger/agent-skills`, then `/plugin install scrapebadger@scrapebadger`
- **Agent Plugins clients:** install this repository; the manifest is [`plugin.json`](plugin.json)
- **MCP only:** `https://mcp.scrapebadger.com/mcp` (OAuth 2.1, or `Authorization: Bearer <API key>`)
- **Cursor, Windsurf, Copilot:** copy `.cursor/rules/`, `.windsurf/rules/` or `.github/copilot-instructions.md` into your project

You need a ScrapeBadger API key: [sign up](https://scrapebadger.com/auth/signup) for 1,000 free credits, or let your agent mint a free trial key ([auth.md](https://scrapebadger.com/auth.md)).

## More

- [Agent guide](https://scrapebadger.com/agents.md) · [Pricing](https://scrapebadger.com/pricing.md) · [Docs](https://docs.scrapebadger.com) · [OpenAPI](https://scrapebadger.com/v1/openapi.json)
- The same skills are published at [scrapebadger.com/.well-known/agent-skills/index.json](https://scrapebadger.com/.well-known/agent-skills/index.json)

MIT licensed.
