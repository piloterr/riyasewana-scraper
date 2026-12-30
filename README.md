<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=riyasewana-scraper"><img src="images/banner.png" alt="Riyasewana Scraper API by Piloterr – scrape Riyasewana data as JSON" width="100%"></a>
</p>

# Riyasewana Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=riyasewana-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Riyasewana Scraper API** lets you extract public data from Riyasewana as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Riyasewana Ad API** — Read one vehicle ad on Riyasewana from its URL: price, mileage, make, model, photos and seller text.
- **Riyasewana Search API** — Search vehicles for sale in Sri Lanka on Riyasewana and get price, year, mileage, town and image for each ad, one results page at a time.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Riyasewana Ad API](#riyasewana-ad-api) | `/v2/riyasewana/ad` | 100 | Read one vehicle ad on Riyasewana from its URL |
| [Riyasewana Search API](#riyasewana-search-api) | `/v2/riyasewana/search` | 100 | Search vehicles for sale in Sri Lanka on Riyasewana and get price, year, mileage, town and image for each ad, one results page at a time. |

## Table of contents

- [How it works](#how-it-works)
- [Riyasewana Ad API](#riyasewana-ad-api)
- [Riyasewana Search API](#riyasewana-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=riyasewana-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Riyasewana Ad API

Read one vehicle ad on Riyasewana from its URL: price, mileage, make, model, photos and seller text.

`GET | POST https://api.piloterr.com/v2/riyasewana/ad` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | URL of one vehicle ad on riyasewana.com. A keyword, a search URL or another website returns 400. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/riyasewana/ad",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://riyasewana.com/buy/suzuki-every-sale-veyangoda-12880239",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type RiyasewanaAd = {
  id?: string;
  url?: string;
  fuel?: string;
  gear?: string;
  make?: string;
  name?: string;
  year?: number;
  image?: string;
  model?: string;
  price?: number;
  views?: number;
  images?: string[];
  options?: string[];
  currency?: string;
  location?: string;
  promoted?: boolean;
  condition?: string;
  engine_cc?: number;
  posted_at?: string;
  mileage_km?: number;
  description?: string;
  seller_name?: string;
  price_display?: string;
  mileage_display?: string;
};

const params = new URLSearchParams({
  "query": "https://riyasewana.com/buy/suzuki-every-sale-veyangoda-12880239",
});

const response = await fetch(`https://api.piloterr.com/v2/riyasewana/ad?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as RiyasewanaAd;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/riyasewana/ad
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://riyasewana.com/buy/suzuki-every-sale-veyangoda-12880239"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "12880239",
  "url": "https://riyasewana.com/buy/suzuki-every-sale-veyangoda-12880239",
  "fuel": "Petrol",
  "gear": "Automatic",
  "make": "Suzuki",
  "name": "Suzuki Every 2017 Van (Used)",
  "year": 2017,
  "image": "https://riyasewana.com/uploads/suzuki-every-2710130810841.jpg",
  "model": "Every",
  "price": 6500000,
  "views": 521,
  "images": [
    "https://riyasewana.com/uploads/suzuki-every-2710130810841.jpg",
    "https://riyasewana.com/thumb/thumbsuzuki-every-2710130810841.jpg"
  ],
  "options": [
    "AIR CONDITION",
    "POWER STEERING"
  ],
  "currency": "LKR",
  "location": "Veyangoda",
  "promoted": true,
  "condition": "Registered (Used)",
  "engine_cc": 660,
  "posted_at": "2026 Dec 27, 9:58 am",
  "mileage_km": 50000,
  "description": "SUZUKI EVERY DA17 - 2017/ Registered 2019\n• Manufactured 2017\n• Registered 2019\n. Second owner\n• 660cc Petrol Engine\n• Automatic Transmis…",
  "seller_name": "example",
  "price_display": "Rs. 6,500,000",
  "mileage_display": "50,000 km"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | Ad id, the number at the end of the URL. |
| `url` | string | Ad URL without its query string. |
| `fuel` | string | Fuel type. |
| `gear` | string | Gearbox, such as Automatic or Manual. |
| `make` | string | Vehicle make. |
| `name` | string | Title of the ad. |
| `year` | integer | Model year. |
| `image` | string | URL of the main photo. |
| `model` | string | Vehicle model. |
| `price` | integer | Asking price in Sri Lankan rupees, or null when the ad gives no figure. |
| `views` | integer | View count shown on the page. |
| `images` | string[] | URLs of the photos and thumbnails. |
| `options` | string[] | Equipment labels. |
| `currency` | string | LKR when price is present, otherwise null. |
| `location` | string | Town of the vehicle. |
| `promoted` | boolean | True when the ad carries a premium badge. |
| `condition` | string | Condition written on the ad. |
| `engine_cc` | integer | Engine size in cc. |
| `posted_at` | string | Ad date and time as written on the page. |
| `mileage_km` | integer | Mileage in kilometres. |
| `description` | string | Free text of the ad. |
| `seller_name` | string | Name the seller shows on the ad. |
| `price_display` | string | Price as written on the page. |
| `mileage_display` | string | Mileage as written on the page. |

## Riyasewana Search API

Search vehicles for sale in Sri Lanka on Riyasewana and get price, year, mileage, town and image for each ad, one results page at a time.

`GET | POST https://api.piloterr.com/v2/riyasewana/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Model keyword, or the URL of a Riyasewana search or category page. The URL of a single ad is refused. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/riyasewana/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "aqua",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type RiyasewanaSearch = {
  results?: {
    id?: string;
    url?: string;
    name?: string;
    year?: number;
    image?: string;
    price?: number;
    currency?: string;
    location?: string;
    promoted?: boolean;
    posted_at?: string;
    mileage_km?: number;
    price_display?: string;
    mileage_display?: string;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "aqua",
});

const response = await fetch(`https://api.piloterr.com/v2/riyasewana/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as RiyasewanaSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/riyasewana/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "aqua"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "12870811",
      "url": "https://riyasewana.com/buy/toyota-aqua-z-sale-hendala-12870811",
      "name": "Toyota Aqua Z Grade 2025 Car",
      "year": 2025,
      "image": "https://riyasewana.com/thumb/thumbtoyota-aqua-z-2522571324881.jpg",
      "price": 15700000,
      "currency": "LKR",
      "location": "Hendala",
      "promoted": true,
      "posted_at": "Yesterday",
      "mileage_km": 35000,
      "price_display": "Rs. 15,700,000",
      "mileage_display": "35,000 km"
    },
    {
      "id": "12866210",
      "url": "https://riyasewana.com/buy/toyota-aqua-gs-sale-kandy-12866210",
      "name": "Toyota Aqua GS 2015 Car",
      "year": 2015,
      "image": "https://riyasewana.com/thumb/thumbtoyota-aqua-gs-2014-1719135612421.jpg",
      "price": 8850000,
      "currency": "LKR",
      "location": "Kandy",
      "promoted": true,
      "posted_at": "Dec 23",
      "mileage_km": 158000,
      "price_display": "Rs. 8,850,000",
      "mileage_display": "158,000 km"
    }
  ],
  "pagination": {
    "next": "https://riyasewana.com/search/aqua?page=2",
    "page": 1,
    "per_page": 41,
    "total_pages": 14,
    "total_results": 559
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Ads of the page: id, name, url, price (rupees), price_display, currency, year, mileage_km, mileage_display, location (town), posted_at, image and promoted. |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].name` | string |  |
| `results[].year` | integer |  |
| `results[].image` | string |  |
| `results[].price` | integer |  |
| `results[].currency` | string |  |
| `results[].location` | string |  |
| `results[].promoted` | boolean |  |
| `results[].posted_at` | string |  |
| `results[].mileage_km` | integer |  |
| `results[].price_display` | string |  |
| `results[].mileage_display` | string |  |
| `pagination` | object | page, per_page (ads on this page), total_results, total_pages and next, the URL of the following page. |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Ad | Search |
|---|---|---|
| cURL (Bash) | [`ad`](examples/curl/ad.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`ad`](examples/php/ad.php) | [`search`](examples/php/search.php) |
| C# | [`ad`](examples/csharp/Ad.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`ad`](examples/go/ad.go) | [`search`](examples/go/search.go) |
| Java | [`ad`](examples/java/AdExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`ad`](examples/ruby/ad.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`ad`](examples/nodejs/ad.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Listing monitoring** — Get alerted when new ads matching your criteria are published.
- **Price benchmarks** — Compute market prices per model, category or location.
- **Sourcing** — Find stock, vehicles, parts or equipment faster than manual browsing.
- **Market analytics** — Measure supply, turnover and pricing trends over time.
- **Data products** — Feed valuation models and dashboards with structured listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Riyasewana plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=riyasewana-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Riyasewana?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/riyasewana/ad` **100**, `/v2/riyasewana/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=riyasewana-scraper) for plans.

### What data does the Riyasewana API return?

Each endpoint returns structured JSON: **Riyasewana Ad** — `id`, `url`, `fuel`, `gear`, `make`, `name`; **Riyasewana Search** — `results[]`, `results[].id`, `results[].url`, `results[].name`, `results[].year`, `results[].image`.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use Piloterr from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@piloterr/sdk`](https://www.npmjs.com/package/@piloterr/sdk) | `npm install @piloterr/sdk` |
| Python | [`piloterr`](https://pypi.org/project/piloterr/) | `pip install piloterr` |
| Go | [`piloterr-go`](https://pkg.go.dev/github.com/piloterr/piloterr-go) | `go get github.com/piloterr/piloterr-go` |
| .NET | [`Piloterr`](https://www.nuget.org/packages/Piloterr) | `dotnet add package Piloterr` |
| Ruby | [`piloterr`](https://rubygems.org/gems/piloterr) | `gem install piloterr` |
| PHP | [`piloterr/sdk`](https://packagist.org/packages/piloterr/sdk) | `composer require piloterr/sdk` |
| Java | [`piloterr-java`](https://github.com/piloterr/piloterr-java) | build from source, see its README |
| CLI | [`@piloterr/cli`](https://www.npmjs.com/package/@piloterr/cli) | `npm install -g @piloterr/cli` |
| MCP server | [`@piloterr/mcp`](https://www.npmjs.com/package/@piloterr/mcp) | `npx -y @piloterr/mcp` |

## Related scrapers

- [Agriaffaires Scraper API](https://github.com/piloterr/agriaffaires-scraper)
- [AllKeyShop Scraper API](https://github.com/piloterr/allkeyshop-scraper)
- [Amber Scraper API](https://github.com/piloterr/amberstudent-scraper)
- [Aqar Scraper API](https://github.com/piloterr/aqar-scraper)
- [Arabam Scraper API](https://github.com/piloterr/arabam-scraper)
- [Artnet Scraper API](https://github.com/piloterr/artnet-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=riyasewana-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=riyasewana-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=riyasewana-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=riyasewana-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Riyasewana is a trademark of its respective owner. This repository is not affiliated with or endorsed by Riyasewana. Examples are released under the MIT license.</sub>
