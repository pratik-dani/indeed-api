# Indeed API

Indeed API for job search and job details, company profiles, reviews and salaries, and salary estimates by title, as JSON. 1 credit per call.

This repo has runnable Python, JavaScript and cURL examples for every Indeed endpoint, MCP setup for AI agents, and real responses recorded from the API in [`samples/`](samples). The API is [Perceptlayer](https://perceptlayer.com/apis/indeed?utm_source=github&utm_medium=referral&utm_campaign=indeed-api): one key for 650+ websites and 3,500+ endpoints, structured JSON, and you pay only for calls that return data.

## Quick start

1. [Sign up](https://perceptlayer.com/signup?utm_source=github&utm_medium=referral&utm_campaign=indeed-api) with your email. New accounts get 100 free credits, no card.
2. Create a key in the [dashboard](https://perceptlayer.com/dashboard/keys?utm_source=github&utm_medium=referral&utm_campaign=indeed-api) and export it: `export API_KEY=sk_live_...`
3. Run an example:

```bash
curl -s "https://api.perceptlayer.com/v1/indeed/jobs?query=software+engineer&location=Berlin&country=DE&job_type=full_time&limit=20" -H "X-API-Key: $API_KEY"
```

Response, shortened from [`samples/jobs.json`](samples/jobs.json):

```json
{
  "success": true,
  "data": {
    "jobs": [
      {
        "id": "61ac648a11df5cc6",
        "title": "Product Designer",
        "company": {
          "name": "Telli",
          "profile_url": "/cmp/Telli"
        },
        "location": {
          "city": "Berlin",
          "state": "BE",
          "country": "DE",
          "country_name": "Deutschland",
          "formatted": "Berlin",
          "latitude": 52.52437,
          "longitude": 13.41053,
          "is_remote": false
        },
        "description_html": "<div><h1 class=\"jobSectionHeader\"><b>about us</b></h1><p><br>\nEvery 10 minutes, 18 million conversations happen between businesses and consumers around the world.</p><p><br>\nFor decades, the consumer side of those conversations sucked: long…",
        "attributes": [
          "Full-time",
          "UI design",
          "Interaction design"
        ],
        "date_published": "2025-07-21 05:00:00",
        "apply_url": "https://jobs.ashbyhq.com/telli/156032e9-0e1d-4f7f-9ac7-c828ba49964d?utm_source=l6jqqRwnQ5"
      },
      {
        "id": "805a70464f904dce",
        "title": "Senior Product Manager (Enterprise)",
        "company": {
          "name": "n8n",
          "profile_url": "/cmp/N8n"
        },
        "location": {
          "city": "Berlin",
          "state": "BE",
  ...
```

## Endpoints

9 endpoints. Every successful call costs 1 credit.

| Endpoint | Request | Required parameters | Recorded response |
| --- | --- | --- | --- |
| [Autocomplete](https://docs.perceptlayer.com/api-reference/indeed/autocomplete?utm_source=github&utm_medium=referral&utm_campaign=indeed-api) | `GET /v1/indeed/autocomplete` | `q`, `country` | [sample](samples/autocomplete.json) |
| [Companies Jobs](https://docs.perceptlayer.com/api-reference/indeed/companies-jobs?utm_source=github&utm_medium=referral&utm_campaign=indeed-api) | `GET /v1/indeed/companies-jobs` | none | [sample](samples/companies-jobs.json) |
| [Companies Profile](https://docs.perceptlayer.com/api-reference/indeed/companies-profile?utm_source=github&utm_medium=referral&utm_campaign=indeed-api) | `GET /v1/indeed/companies-profile` | none | [sample](samples/companies-profile.json) |
| [Companies Reviews](https://docs.perceptlayer.com/api-reference/indeed/companies-reviews?utm_source=github&utm_medium=referral&utm_campaign=indeed-api) | `GET /v1/indeed/companies-reviews` | `company` | [sample](samples/companies-reviews.json) |
| [Companies Salaries](https://docs.perceptlayer.com/api-reference/indeed/companies-salaries?utm_source=github&utm_medium=referral&utm_campaign=indeed-api) | `GET /v1/indeed/companies-salaries` | `company` | [sample](samples/companies-salaries.json) |
| [Companies Search](https://docs.perceptlayer.com/api-reference/indeed/companies-search?utm_source=github&utm_medium=referral&utm_campaign=indeed-api) | `GET /v1/indeed/companies-search` | `q` | [sample](samples/companies-search.json) |
| [Jobs](https://docs.perceptlayer.com/api-reference/indeed/jobs?utm_source=github&utm_medium=referral&utm_campaign=indeed-api) | `GET /v1/indeed/jobs` | `query` | [sample](samples/jobs.json) |
| [Jobs Details](https://docs.perceptlayer.com/api-reference/indeed/jobs-details?utm_source=github&utm_medium=referral&utm_campaign=indeed-api) | `GET /v1/indeed/jobs-details` | `job_key` | [sample](samples/jobs-details.json) |
| [Salaries Estimate](https://docs.perceptlayer.com/api-reference/indeed/salaries-estimate?utm_source=github&utm_medium=referral&utm_campaign=indeed-api) | `GET /v1/indeed/salaries-estimate` | `title`, `location` | [sample](samples/salaries-estimate.json) |

Full parameter reference: [docs.perceptlayer.com](https://docs.perceptlayer.com/api-reference/indeed/jobs?utm_source=github&utm_medium=referral&utm_campaign=indeed-api). OpenAPI: [`https://perceptlayer.com/openapi.json`](https://perceptlayer.com/openapi.json).

## What you can get

The Indeed API returns Indeed jobs, company and salary data as JSON through 9 endpoints.

- **Jobs:** `jobs` takes a `query`, with `location`, `country`, `radius` and `radius_unit` (MILES or KILOMETERS), `job_type` (full_time, part_time, contract, internship or remote), `sort` (relevance or date), `limit`, `cursor`, `hl` and `gl`. `jobs-details` takes a `job_key`, with `country`.
- **Companies:** `companies-search` takes `q`; `companies-profile` and `companies-jobs` take a `company` or an `employer_key`, and `companies-jobs` also takes `limit` and `cursor`.
- **Reviews:** `companies-reviews` takes a `company`, with `start`, `sort` (date, rating_asc or rating_desc), `fcountry`, `fjobtitle` and `ftopic` (wlbalance, paybenefits, jobsecadv, mgmt or culture).
- **Salaries:** `companies-salaries` takes a `company`, with `job_category`; `salaries-estimate` takes a `title` and a `location`.
- **Autocomplete:** `autocomplete` takes `q` and a `country`, with `type` (title, location, company or skill), `language` and `count`.

The company, salary, detail and autocomplete endpoints take a `country` of US, GB, UK or DE.

The recorded `jobs` call for "software engineer" in Berlin, Germany (full time, `limit` 20) returns `jobs`, each with `id`, `title`, `company` (name and profile URL), `location` (city, country, coordinates and `is_remote`), `description_html`, `attributes`, `date_published` and `apply_url`. It also returns `pagination` with `next_cursor` and `has_more`, and `metadata` with `total_results`.

## Examples

### Python

[`examples/python/jobs.py`](examples/python/jobs.py)

```python
import json
import os

import requests

params = {
    "query": "software engineer",
    "location": "Berlin",
    "country": "DE",
    "job_type": "full_time",
    "limit": "20",
}

response = requests.get(
    "https://api.perceptlayer.com/v1/indeed/jobs",
    params=params,
    headers={"X-API-Key": os.environ["API_KEY"]},
    timeout=60,
)
if not response.ok:
    raise SystemExit(response.json()["error"]["message"])

print("credits used:", response.headers["X-Credits-Used"])
print(json.dumps(response.json(), indent=2)[:4000])
```

### JavaScript (Node.js 18+)

[`examples/javascript/jobs.mjs`](examples/javascript/jobs.mjs)

```js
const url = new URL("https://api.perceptlayer.com/v1/indeed/jobs");
url.searchParams.set("query", "software engineer");
url.searchParams.set("location", "Berlin");
url.searchParams.set("country", "DE");
url.searchParams.set("job_type", "full_time");
url.searchParams.set("limit", "20");

const response = await fetch(url, {
  headers: { "X-API-Key": process.env.API_KEY },
  signal: AbortSignal.timeout(60_000),
});
const body = await response.json();
if (!response.ok) throw new Error(body.error.message);

console.log("credits used:", response.headers.get("X-Credits-Used"));
console.log(JSON.stringify(body, null, 2).slice(0, 4000));
```

### cURL

[`examples/curl.sh`](examples/curl.sh) calls every endpoint with example parameters.

## Use from AI agents (MCP)

Perceptlayer runs a remote MCP server at `https://api.perceptlayer.com/mcp`. An agent finds the Indeed endpoints with `search_endpoints`, reads their parameters with `get_endpoint` and calls them with `call_endpoint`.

Claude Code:

```bash
claude mcp add --transport http perceptlayer https://api.perceptlayer.com/mcp --header "X-API-Key: $API_KEY"
```

Cursor: [`examples/mcp/cursor.json`](examples/mcp/cursor.json). VS Code: [`examples/mcp/vscode.json`](examples/mcp/vscode.json). Claude and ChatGPT connectors can sign in with OAuth instead of a key. Setup for other clients: [docs.perceptlayer.com/ai-agents](https://docs.perceptlayer.com/ai-agents?utm_source=github&utm_medium=referral&utm_campaign=indeed-api).

## Use cases

- Track openings for a role across cities
- Watch which companies are hiring in a market, and list a company's open jobs
- Compare company reviews by topic, such as pay and benefits or management
- Benchmark salaries for a job title in a location, or across a company's job categories
- Build a job board or alert for a niche

## Pricing

- 1 credit per successful call. Invalid parameters, empty results, rate limits and source outages cost nothing; the `X-Credits-Used` header reports each call's cost.
- 100 free credits on signup, no card.
- Prepaid packs, no subscription: from $15 for 10,000 credits ($1.50 per 1,000 calls) down to $0.60 per 1,000. Credits last 12 months. [Pricing](https://perceptlayer.com/pricing?utm_source=github&utm_medium=referral&utm_campaign=indeed-api).

## FAQ

#### Do I need an Indeed publisher account?

No. You call this Indeed API with your Perceptlayer key in the `X-API-Key` header, with no Indeed account to set up.

#### How much does the Indeed API cost?

Each successful call costs one credit. New accounts get free credits to start, and credit packs bring the price down as you scale.

#### Can I get company reviews and salaries, not only jobs?

Yes. `companies-reviews` and `companies-salaries` take a `company`, and `salaries-estimate` takes a job `title` and a `location`.

#### What format are responses in?

Every endpoint returns JSON. In the recorded `jobs` response, job descriptions come as HTML in `description_html`; everything else is structured fields.

## More website APIs

Same key, same JSON conventions: [AliExpress](https://github.com/pratik-dani/aliexpress-api) · [Amazon](https://github.com/pratik-dani/amazon-api) · [Zillow](https://github.com/pratik-dani/zillow-api) · [Google Maps](https://github.com/pratik-dani/google-maps-api) · [Google Flights](https://github.com/pratik-dani/google-flights-api) · [Booking.com](https://github.com/pratik-dani/booking-api) · [Airbnb](https://github.com/pratik-dani/airbnb-api) · [Walmart](https://github.com/pratik-dani/walmart-api) · [Trustpilot](https://github.com/pratik-dani/trustpilot-api) · [Google Trends](https://github.com/pratik-dani/google-trends-api) · [Google Finance](https://github.com/pratik-dani/google-finance-api) · [Trainline](https://github.com/pratik-dani/trainline-api). All 650+ websites and 3,500+ endpoints: [perceptlayer.com/apis](https://perceptlayer.com/apis?utm_source=github&utm_medium=referral&utm_campaign=indeed-api).

## License

The examples in this repo are MIT licensed. Calls go to the Perceptlayer API under its [terms](https://perceptlayer.com/legal/terms?utm_source=github&utm_medium=referral&utm_campaign=indeed-api).
