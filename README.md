# pc-parts-sold-prices

Agent skills for pricing used PC parts with real eBay sold prices from [pcprice.watch](https://www.pcprice.watch).

| Skill | What it does |
|---|---|
| [`pc-parts-sold-prices`](skills/pc-parts-sold-prices/SKILL.md) | Sold-price median and range for a used GPU, CPU, RAM kit, motherboard or PSU in 7 eBay markets; price history; whole-PC value; eBay listing price check |

## Install

```bash
npx skills add MariosTheof/pc-parts-sold-prices
```

In Claude Code, as a plugin (skill plus the MCP server):

```
/plugin install pc-parts-sold-prices --marketplace MariosTheof/pc-parts-sold-prices
```

In Gemini CLI, as an extension (skill plus the MCP server):

```bash
gemini extensions install https://github.com/MariosTheof/pc-parts-sold-prices
```

In Kiro, add this repository's URL as a power; it reads `plugin.json`, `mcp.json` and `skills/`.

The skill works with Claude Code, Codex, Cursor, GitHub Copilot, Gemini CLI and other agents that read `SKILL.md` files. The skill calls the public pcprice.watch MCP endpoint with one `curl` request; no account or API key.

Prefer MCP? Connect `https://www.pcprice.watch/check/mcp` directly: [setup](https://www.pcprice.watch/mcp).

## Affiliate links

We earn a commission on some purchases made through the eBay links that `find_listings` and `check_ebay_listing` return. They are eBay Partner Network links. Listings are ordered by price, never by what eBay pays us.

## Data and licence

Prices are completed eBay sales, refreshed every 8 hours. The data is [CC BY-NC 4.0](https://creativecommons.org/licenses/by-nc/4.0/): credit it with a link to the page the numbers came from. Commercial reuse needs permission: contact@pcprice.watch.

The skill files in this repository are MIT licensed.

## Support and privacy

Questions or problems: contact@pcprice.watch or [open an issue](https://github.com/MariosTheof/pc-parts-sold-prices/issues). [Privacy policy](https://www.pcprice.watch/privacy-policy).
