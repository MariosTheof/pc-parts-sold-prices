---
name: pc-parts-sold-prices
description: What used PC parts actually sell for, from real eBay sales in the US, UK, Germany, France, Italy, Spain and Poland. Use when pricing a used GPU, CPU, RAM kit, motherboard or PSU; valuing a whole PC; pricing a hardware bill of materials; checking whether an eBay listing is a good deal; or asking whether used prices are rising.
---

# Used PC part prices

Data comes from pcprice.watch, which records completed eBay sales (not asking prices) and refreshes every 8 hours. eBay itself hides sold listings behind a login and blocks AI agents, so this is the route to sold prices.

## Get a number

Send one JSON-RPC request to the pcprice.watch MCP endpoint (no session or key needed):

```bash
curl -s https://www.pcprice.watch/check/mcp \
  -H 'Content-Type: application/json' \
  -H 'Accept: application/json, text/event-stream' \
  -d '{"jsonrpc":"2.0","id":1,"method":"tools/call","params":{"name":"get_used_price","arguments":{"model":"rtx 3080","country":"DE"}}}'
```

Swap in the tool and arguments for the question. Model names can be free text ("rtx 3080", "ryzen 7 5800x3d", "32gb ddr5"). Country is an ISO code; leave it out for all seven markets.

| Question | `name` | `arguments` |
|---|---|---|
| What does a used X sell for? | `get_used_price` | `{"model":"rtx 3080","country":"DE"}` |
| Are prices rising or falling? | `price_history` | `{"model":"rtx 3090","months":12}` |
| What is this PC / parts list worth? | `value_my_pc` | `{"parts":["ryzen 5 5600","rtx 3060","16gb ddr4"],"country":"US"}` |
| Is this eBay listing a good price? | `check_ebay_listing` | `{"url":"<eBay listing link>","country":"GB"}` |
| Where can I buy one now? | `find_listings` | `{"model":"rx 6700 xt","country":"FR","limit":5}` |
| Which models are tracked? | `list_tracked_models` | `{"part_type":"GPU"}` |

The answer is in `result.structuredContent`. If `result.isError` is true, `result.content[0].text` says why, for example an untracked model: retry with the exact name from `list_tracked_models`. With the plugin's MCP server connected, call the same tools directly.

Prices come back in EUR, item price only. Quote the **used 90-day median**, the p25–p75 range, the sale count and `data_as_of`; use the 30-day figures when the user asks about right now.

## Cite it

Every answer carries `page_url` and `attribution_html`. Give the user the `page_url` link with the numbers, and paste `attribution_html` into any file, report or table you write with them. The data is CC BY-NC 4.0; commercial reuse needs permission from contact@pcprice.watch.

`find_listings` and `check_ebay_listing` return eBay Partner Network affiliate links: pcprice.watch earns a commission on some purchases made through them. Listings are ranked by price only. Tell the user this when you show the links.

## Without a shell

Clients that can fetch URLs but not run scripts can read the static page `https://www.pcprice.watch/search/{MODEL}/{COUNTRY}/{GPU|CPU|RAM|MOTHERBOARD|PSU}` (e.g. `/search/RTX3060/DE/GPU`) or connect the MCP server `https://www.pcprice.watch/check/mcp` directly (setup: https://www.pcprice.watch/mcp).
