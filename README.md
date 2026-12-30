<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=avtonet-scraper"><img src="images/banner.png" alt="Avto.net Scraper API by Piloterr – scrape Avto.net data as JSON" width="100%"></a>
</p>

# Avto.net Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=avtonet-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Avto.net Scraper API** lets you extract public data from Avto.net as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Avto.net Ad API** — Read one Avto.net car ad from its URL: price, year, mileage, engine, equipment text, photos and seller details, for market analysis.
- **Avto.net Search API** — List used and new cars on Avto.net by brand or results URL, with price, year, mileage, fuel and gearbox, to follow the Slovenian market.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Avto.net Ad API](#avtonet-ad-api) | `/v2/avtonet/ad` | 100 | Read one Avto.net car ad from its URL |
| [Avto.net Search API](#avtonet-search-api) | `/v2/avtonet/search` | 100 | List used and new cars on Avto.net by brand or results URL, with price, year, mileage, fuel and gearbox, to follow the Slovenian market. |

## Table of contents

- [How it works](#how-it-works)
- [Avto.net Ad API](#avtonet-ad-api)
- [Avto.net Search API](#avtonet-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=avtonet-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Avto.net Ad API

Read one Avto.net car ad from its URL: price, year, mileage, engine, equipment text, photos and seller details, for market analysis.

`GET | POST https://api.piloterr.com/v2/avtonet/ad` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | URL of one avto.net ad with its numeric id, such as a url value from Avto.net Search. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/avtonet/ad",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.avto.net/Ads/details.asp?id=23187690",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type AvtoNetAd = {
  id?: string;
  co2?: string;
  url?: string;
  fuel?: string;
  name?: string;
  year?: number;
  color?: string;
  doors?: string;
  image?: string;
  phone?: string;
  power?: number;
  price?: number;
  images?: string[];
  mileage?: number;
  interior?: string;
  location?: string;
  body_type?: string;
  condition?: string;
  consumption?: string;
  description?: string;
  seller_name?: string;
  transmission?: string;
  power_display?: string;
  price_display?: string;
  emission_class?: string;
  [key: string]: unknown;
};

const params = new URLSearchParams({
  "query": "https://www.avto.net/Ads/details.asp?id=23187690",
});

const response = await fetch(`https://api.piloterr.com/v2/avtonet/ad?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as AvtoNetAd;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/avtonet/ad
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.avto.net/Ads/details.asp?id=23187690"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "23187690",
  "co2": "128.0 g / km",
  "url": "https://www.avto.net/Ads/details.asp?id=23187690",
  "fuel": "diesel motor",
  "name": "Volkswagen Passat Variant 2.0 TDI BMT DSG + KLJUKA Z ENOLETNIM JAMSTVOM (2021)",
  "year": 2021,
  "color": "srebrna metalik",
  "doors": "5 vr.",
  "image": "https://images.avto.net/photo/23187690/1041938_HD.jpg",
  "phone": "example",
  "power": 110,
  "price": 12990,
  "images": [
    "https://images.avto.net/photo/23187690/1041938_HD.jpg",
    "https://images.avto.net/photo/23187690/3042047_small.jpg"
  ],
  "mileage": 194855,
  "interior": "temno siva / blago",
  "location": "Kočevje 21, ČRNOMELJ",
  "body_type": "karavan",
  "condition": "rabljeno / ima jamstvo",
  "consumption": "od 4,9 lit. / 100 km",
  "description": "_________________________________________________________________________________ Če se odločite za financiranje nakupa vozila preko Rena…",
  "seller_name": "example",
  "transmission": "avtomatski menjalnik",
  "power_display": "110 kW (150 KM), 1968 ccm",
  "price_display": "12.990 €",
  "emission_class": "Euro 6d"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | Numeric identifier of the ad. |
| `co2` | string | CO2 emissions. |
| `url` | string | Canonical URL of the ad. |
| `fuel` | string | Fuel type. |
| `name` | string | Title of the ad page. |
| `year` | integer | Year of first registration. |
| `color` | string | Exterior colour. |
| `doors` | string | Number of doors as written. |
| `image` | string | URL of the main photo. |
| `phone` | string | Phone number shown in the seller block. |
| `power` | integer | Engine power in kW. |
| `price` | integer | Asking price in euros. |
| `images` | string[] | URLs of the photos, thumbnails included. |
| `mileage` | integer | Mileage in kilometres. |
| `interior` | string | Interior colour and material. |
| `location` | string | Place where the car can be seen. |
| `body_type` | string | Body style. |
| `condition` | string | Age category, such as used, with warranty. |
| `consumption` | string | Combined fuel consumption. |
| `description` | string | Seller notes of the ad. |
| `seller_name` | string | Name shown in the seller block. |
| `transmission` | string | Gearbox type. |
| `power_display` | string | Engine line: power in kW and hp, displacement. |
| `price_display` | string | Price as written on the ad. |
| `emission_class` | string | European emission standard. |

## Avto.net Search API

List used and new cars on Avto.net by brand or results URL, with price, year, mileage, fuel and gearbox, to follow the Slovenian market.

`GET | POST https://api.piloterr.com/v2/avtonet/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | A car brand as Avto.net writes it, or the URL of an avto.net results page (an ad URL is refused). |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/avtonet/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "BMW",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type AvtoNetSearch = {
  results?: {
    id?: string;
    url?: string;
    fuel?: string;
    name?: string;
    year?: number;
    image?: string;
    price?: number;
    mileage?: number;
    transmission?: string;
    price_display?: string;
    mileage_display?: string;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: unknown;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "BMW",
});

const response = await fetch(`https://api.piloterr.com/v2/avtonet/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as AvtoNetSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/avtonet/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "BMW"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "22679443",
      "url": "https://www.avto.net/Ads/details.asp?id=22679443",
      "fuel": "diesel motor",
      "name": "BMW serija X6: xDrive40d Avt. M SPORT|HUD|PANO|LED|ACC",
      "year": 2023,
      "image": "https://images.avto.net/photo/22679443/1063553.jpg",
      "price": 74990,
      "mileage": 85000,
      "transmission": "avtomatski menjalnik",
      "price_display": "74.990 €",
      "mileage_display": "85.000 km"
    },
    {
      "id": "22906531",
      "url": "https://www.avto.net/Ads/details.asp?id=22906531",
      "fuel": "bencinski motor",
      "name": "BMW serija 5 Touring: 520i Luxury line-LASER-VIRTUAL-KAMERA-USNJE",
      "year": 2022,
      "image": "https://images.avto.net/photo/22906531/1039119.jpg",
      "price": 23900,
      "mileage": 179000,
      "transmission": "avtomatski menjalnik",
      "price_display": "23.900 €",
      "mileage_display": "179.000 km"
    }
  ],
  "pagination": {
    "next": "https://www.avto.net/Ads/results.asp?znamka=BMW&model=&modelID=&tip=&znamka2=&model2=&tip2=&znamka3=&model3=&tip3=&cenaMin=0&cenaMax=9999…",
    "page": 1,
    "per_page": 48,
    "total_pages": null,
    "total_results": 1000
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Listings of the page: id, name, url, price (number, euros), price_display, image, year, mileage (km), mileage_display, fuel and transmission. |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].fuel` | string |  |
| `results[].name` | string |  |
| `results[].year` | integer |  |
| `results[].image` | string |  |
| `results[].price` | integer |  |
| `results[].mileage` | integer |  |
| `results[].transmission` | string |  |
| `results[].price_display` | string |  |
| `results[].mileage_display` | string |  |
| `pagination` | object | page, per_page (listings returned), total_results as announced by the site, total_pages (null) and next, the URL of the following page or null. |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | null |  |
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
- **One API key, hundreds of sources** — Avto.net plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=avtonet-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Avto.net?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/avtonet/ad` **100**, `/v2/avtonet/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=avtonet-scraper) for plans.

### What data does the Avto.net API return?

Each endpoint returns structured JSON: **Avto.net Ad** — `id`, `co2`, `url`, `fuel`, `name`, `year`; **Avto.net Search** — `results[]`, `results[].id`, `results[].url`, `results[].fuel`, `results[].name`, `results[].year`.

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
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=avtonet-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=avtonet-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=avtonet-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=avtonet-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Avto.net is a trademark of its respective owner. This repository is not affiliated with or endorsed by Avto.net. Examples are released under the MIT license.</sub>
