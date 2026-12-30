<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=globalspec-scraper"><img src="images/banner.png" alt="GlobalSpec Scraper API by Piloterr – scrape GlobalSpec data as JSON" width="100%"></a>
</p>

# GlobalSpec Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=globalspec-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr GlobalSpec Scraper API** lets you extract public data from GlobalSpec as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **GlobalSpec Search API** — Search GlobalSpec industrial products and services by keyword, and get part numbers, descriptions, categories, suppliers and datasheet links.
- **GlobalSpec Supplier API** — Get a GlobalSpec supplier profile: description, address, phone numbers, website, social links and product categories.
- **GlobalSpec Suppliers API** — List the suppliers of a GlobalSpec product category from its ID or URL, with their type, headquarters, website and catalog links.

Use it for lead generation, CRM enrichment, market mapping, investment research or job market analytics.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [GlobalSpec Search API](#globalspec-search-api) | `/v2/globalspec/search` | 100 | Search GlobalSpec industrial products and services by keyword, and get part numbers, descriptions, categories, suppliers and datasheet links. |
| [GlobalSpec Supplier API](#globalspec-supplier-api) | `/v2/globalspec/supplier` | 100 | Get a GlobalSpec supplier profile |
| [GlobalSpec Suppliers API](#globalspec-suppliers-api) | `/v2/globalspec/suppliers` | 100 | List the suppliers of a GlobalSpec product category from its ID or URL, with their type, headquarters, website and catalog links. |

## Table of contents

- [How it works](#how-it-works)
- [GlobalSpec Search API](#globalspec-search-api)
- [GlobalSpec Supplier API](#globalspec-supplier-api)
- [GlobalSpec Suppliers API](#globalspec-suppliers-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=globalspec-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## GlobalSpec Search API

Search GlobalSpec industrial products and services by keyword, and get part numbers, descriptions, categories, suppliers and datasheet links.

`GET | POST https://api.piloterr.com/v2/globalspec/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | A keyword, or a globalspec.com search URL without filters. |
| `return_page_source` | boolean | — | When true, returns the page HTML in `result` instead of the parsed fields. Default false. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/globalspec/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "ball valve",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type GlobalspecSearch = {
  results?: {
    id?: string;
    url?: string;
    name?: string;
    title?: string;
    sellers?: {
      id?: number;
      name?: string;
      types?: string[];
      product_url?: string;
    }[];
    category?: {
      id?: number;
      name?: string;
      path?: string[];
    };
    position?: number;
    supplier?: {
      id?: number;
      url?: string;
      logo?: string;
      name?: string;
      types?: string[];
      directory?: string;
    };
    is_service?: boolean;
    description?: string;
    part_number?: string;
    datasheet_url?: unknown;
    similar_total?: number;
    similar_products?: {
      id?: string;
      url?: string;
      name?: string;
      title?: string;
      sellers?: Record<string, unknown>[];
      category?: Record<string, unknown>;
      supplier?: Record<string, unknown>;
      is_service?: boolean;
      description?: string;
      part_number?: string;
      datasheet_url?: unknown;
    }[];
  }[];
  pagination?: {
    next?: unknown;
    page?: number;
    per_page?: number;
    total_pages?: unknown;
    total_results?: number;
  };
  search_term?: string;
};

const params = new URLSearchParams({
  "query": "ball valve",
});

const response = await fetch(`https://api.piloterr.com/v2/globalspec/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as GlobalspecSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/globalspec/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "ball valve"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "7e3a29f3-f145-41f3-b12a-02393cec6691",
      "url": "https://www.globalspec.com/product/detail?productId=7e3a29f3-f145-41f3-b12a-02393cec6691&comp=2609",
      "name": "Omni Ball Valve",
      "title": "Omni Ball Valve -- omni-ball-valve",
      "sellers": [
        {}
      ],
      "category": {
        "id": 2609,
        "name": "Industrial Valves",
        "path": [
          "Flow Control and Fluid Transfer"
        ]
      },
      "position": 1,
      "supplier": {
        "id": 93331,
        "url": "https://www.globalspec.com/supplier/profile/AsahiAmerica",
        "logo": "https://www.globalspec.com/AsahiAmerica/LOGO.JPG",
        "name": "Asahi/America, Inc.",
        "types": [
          "manufacturer"
        ],
        "directory": "AsahiAmerica"
      },
      "is_service": false,
      "description": "Please click here to find your CAD model.If you would like Revit models of this product please contact us via the REQUEST INFORMATION form.",
      "part_number": "omni-ball-valve",
      "datasheet_url": null,
      "similar_total": 2249,
      "similar_products": [
        {}
      ]
    }
  ],
  "pagination": {
    "next": null,
    "page": 1,
    "per_page": 50,
    "total_pages": null,
    "total_results": 10000
  },
  "search_term": "ball valve"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] |  |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].name` | string |  |
| `results[].title` | string |  |
| `results[].sellers[]` | object[] |  |
| `results[].category` | object |  |
| `results[].position` | integer |  |
| `results[].supplier` | object |  |
| `results[].is_service` | boolean |  |
| `results[].description` | string |  |
| `results[].part_number` | string |  |
| `results[].datasheet_url` | null |  |
| `results[].similar_total` | integer |  |
| `results[].similar_products[]` | object[] |  |
| `pagination` | object |  |
| `pagination.next` | null |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | null |  |
| `pagination.total_results` | integer |  |
| `search_term` | string |  |

## GlobalSpec Supplier API

Get a GlobalSpec supplier profile: description, address, phone numbers, website, social links and product categories.

`GET | POST https://api.piloterr.com/v2/globalspec/supplier` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | The `directory` given by GlobalSpec Search or Suppliers, or a globalspec.com/supplier/profile URL. |
| `return_page_source` | boolean | — | When true, returns the page HTML in `result` instead of the parsed fields. Default false. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/globalspec/supplier",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "AsahiAmerica",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type GlobalspecSupplier = {
  id?: number;
  url?: string;
  logo?: string;
  name?: string;
  faxes?: string[];
  types?: string[];
  phones?: string[];
  address?: string;
  website?: string;
  directory?: string;
  categories?: unknown[];
  description?: string;
  social_links?: {
    blog?: string;
    twitter?: string;
    youtube?: string;
    facebook?: string;
    linkedin?: string;
  };
};

const params = new URLSearchParams({
  "query": "AsahiAmerica",
});

const response = await fetch(`https://api.piloterr.com/v2/globalspec/supplier?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as GlobalspecSupplier;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/globalspec/supplier
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "AsahiAmerica"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": 93331,
  "url": "https://www.globalspec.com/supplier/profile/AsahiAmerica",
  "logo": "https://www.globalspec.com/AsahiAmerica/LOGO.JPG",
  "name": "Asahi/America, Inc.",
  "faxes": [
    "(800) 426-7058"
  ],
  "types": [
    "manufacturer"
  ],
  "phones": [
    "(781) 321-5409"
  ],
  "address": "655 Andover St., PO Box 1108, Lawrence, MA 01843 United States",
  "website": "https://www.asahi-america.com/",
  "directory": "AsahiAmerica",
  "categories": [],
  "description": "Plastics. Purity. Performance. Problem Solved. Your Experts in Plastics™ Asahi/America is the leading manufacturer and distributor of the…",
  "social_links": {
    "blog": "https://www.asahi-america.com/about-us/news/?_paged=3",
    "twitter": "http://twitter.com/AsahiAmerica",
    "youtube": "https://www.youtube.com/channel/UC8KlJuMczL7Mu_bAlBXjgLA",
    "facebook": "http://www.facebook.com/AsahiAmericaInc?fref=ts",
    "linkedin": "https://www.linkedin.com/company/asahi-america/"
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | integer |  |
| `url` | string |  |
| `logo` | string |  |
| `name` | string |  |
| `faxes` | string[] |  |
| `types` | string[] |  |
| `phones` | string[] |  |
| `address` | string |  |
| `website` | string |  |
| `directory` | string |  |
| `categories` | any[] |  |
| `description` | string |  |
| `social_links` | object |  |
| `social_links.blog` | string |  |
| `social_links.twitter` | string |  |
| `social_links.youtube` | string |  |
| `social_links.facebook` | string |  |
| `social_links.linkedin` | string |  |

## GlobalSpec Suppliers API

List the suppliers of a GlobalSpec product category from its ID or URL, with their type, headquarters, website and catalog links.

`GET | POST https://api.piloterr.com/v2/globalspec/suppliers` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | A category ID, such as `results[].category.id` of GlobalSpec Search, or a globalspec.com/suppliers URL. |
| `return_page_source` | boolean | — | When true, returns the page HTML in `result` instead of the parsed fields. Default false. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/globalspec/suppliers",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "95",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type GlobalspecSuppliers = {
  results?: {
    id?: number;
    url?: string;
    logo?: string;
    name?: string;
    types?: string[];
    website?: string;
    directory?: string;
    resources?: {
      url?: string;
      type?: string;
      title?: string;
    }[];
    description?: string;
    headquarters?: string;
  }[];
  category?: {
    id?: number;
    name?: string;
  };
  pagination?: {
    next?: unknown;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "95",
});

const response = await fetch(`https://api.piloterr.com/v2/globalspec/suppliers?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as GlobalspecSuppliers;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/globalspec/suppliers
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "95"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": 90800,
      "url": "https://www.globalspec.com/supplier/profile/ifmefector",
      "logo": "https://www.globalspec.com/ifmefector/LOGO.JPG",
      "name": "ifm efector inc.",
      "types": [
        "manufacturer"
      ],
      "website": "https://www.ifm.com/us/en/",
      "directory": "ifmefector",
      "resources": [
        {}
      ],
      "description": "We are committed to helping our customers succeed in their business. ifm efector is a subsidiary of the global company, ifm electronic gm…",
      "headquarters": "United States"
    }
  ],
  "category": {
    "id": 95,
    "name": "Pressure Switches"
  },
  "pagination": {
    "next": null,
    "page": 1,
    "per_page": 15,
    "total_pages": 51,
    "total_results": 758
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] |  |
| `results[].id` | integer |  |
| `results[].url` | string |  |
| `results[].logo` | string |  |
| `results[].name` | string |  |
| `results[].types` | string[] |  |
| `results[].website` | string |  |
| `results[].directory` | string |  |
| `results[].resources[]` | object[] |  |
| `results[].description` | string |  |
| `results[].headquarters` | string |  |
| `category` | object |  |
| `category.id` | integer |  |
| `category.name` | string |  |
| `pagination` | object |  |
| `pagination.next` | null |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Search | Supplier | Suppliers |
|---|---|---|---|
| cURL (Bash) | [`search`](examples/curl/search.sh) | [`supplier`](examples/curl/supplier.sh) | [`suppliers`](examples/curl/suppliers.sh) |
| PHP | [`search`](examples/php/search.php) | [`supplier`](examples/php/supplier.php) | [`suppliers`](examples/php/suppliers.php) |
| C# | [`search`](examples/csharp/Search.cs) | [`supplier`](examples/csharp/Supplier.cs) | [`suppliers`](examples/csharp/Suppliers.cs) |
| Go | [`search`](examples/go/search.go) | [`supplier`](examples/go/supplier.go) | [`suppliers`](examples/go/suppliers.go) |
| Java | [`search`](examples/java/SearchExample.java) | [`supplier`](examples/java/SupplierExample.java) | [`suppliers`](examples/java/SuppliersExample.java) |
| Ruby | [`search`](examples/ruby/search.rb) | [`supplier`](examples/ruby/supplier.rb) | [`suppliers`](examples/ruby/suppliers.rb) |
| Node.js | [`search`](examples/nodejs/search.mjs) | [`supplier`](examples/nodejs/supplier.mjs) | [`suppliers`](examples/nodejs/suppliers.mjs) |

## Practical use cases

- **Lead generation** — Build target account lists from public company data.
- **CRM enrichment** — Keep firmographics, websites and descriptions up to date.
- **Market mapping** — Map competitors and segments across countries and industries.
- **Investment research** — Screen companies, funding and signals for deal flow.
- **Job market analytics** — Track hiring, roles and salaries where available.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — GlobalSpec plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=globalspec-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape GlobalSpec?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/globalspec/search` **100**, `/v2/globalspec/supplier` **100**, `/v2/globalspec/suppliers` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=globalspec-scraper) for plans.

### What data does the GlobalSpec API return?

Each endpoint returns structured JSON: **GlobalSpec Search** — `results[]`, `results[].id`, `results[].url`, `results[].name`, `results[].title`, `results[].sellers[]`; **GlobalSpec Supplier** — `id`, `url`, `logo`, `name`, `faxes`, `types`; **GlobalSpec Suppliers** — `results[]`, `results[].id`, `results[].url`, `results[].logo`, `results[].name`, `results[].types`.

### Can I get the raw HTML instead of JSON?

Yes. Set `return_page_source=true` and the response becomes `{"result": "..."}` with the page source.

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

- [Capterra Scraper API](https://github.com/piloterr/capterra-scraper)
- [ClearedJobs Scraper API](https://github.com/piloterr/clearedjobs-scraper)
- [Company Database Scraper API](https://github.com/piloterr/company-data-api)
- [Crunchbase Scraper API](https://github.com/piloterr/crunchbase-scraper)
- [Europages Scraper API](https://github.com/piloterr/europages-scraper)
- [Fiverr Scraper API](https://github.com/piloterr/fiverr-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=globalspec-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=globalspec-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=globalspec-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=globalspec-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>GlobalSpec is a trademark of its respective owner. This repository is not affiliated with or endorsed by GlobalSpec. Examples are released under the MIT license.</sub>
