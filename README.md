# Trucking Insurance Leads: FMCSA Policy Renewals and Cancellations

[![Apify Actor](https://img.shields.io/badge/Apify-Actor-blue?logo=apify)](https://apify.com/Turboextract/trucking-insurance-leads)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Pricing](https://img.shields.io/badge/pricing-%240.002%20per%20lead-brightgreen)](#pricing)

**Find US trucking companies whose liability insurance is near its renewal date or was just cancelled.** Each row has the carrier, phone, email, current insurer, policy date, coverage, power units, drivers, cargo and hazmat flag. Filter by state, fleet size, insurer or days to renewal. No API key.

On 13 December 2026, 7,845 active carriers had a policy anniversary in the next 30 days, and 1,663 of them run 10 or more power units. Another 659 carriers lost their liability policy in the 30 days before and had no active filing.

**Try it now →** [apify.com/Turboextract/trucking-insurance-leads](https://apify.com/Turboextract/trucking-insurance-leads)

---

## Why this exists

- FMCSA keeps insurance filings, cancellations and carrier contacts in separate tables.
- Filings show a policy date but not when it renews.
- A cancelled policy is often replaced the same day, so a raw cancellation list is full of insured carriers.
- Agents want carriers to call 30 to 60 days before renewal, filtered by state and fleet size.

---

## Who this is for

- **Truck insurance agents and brokers** building an X-date call list
- **Insurers and MGAs** tracking competitors by state and fleet size
- **Freight brokers** checking for carriers without coverage
- **Premium finance and factoring** companies
- **Safety and compliance** consultants

---

## What you get

```json
{
  "leadType": "renewal",
  "companyName": "CHIPPEWA TRANSPORTATION INC",
  "dbaName": null,
  "usdotNumber": "1930250",
  "docketNumber": "MC689683",
  "estimatedRenewalDate": "2027-01-02",
  "daysUntilRenewal": 20,
  "cancellationDate": null,
  "hasActiveLiabilityFiling": true,
  "insurer": "ACUITY, A MUTUAL INSURANCE COMPANY",
  "policyEffectiveDate": "2026-01-02",
  "coverageAmount": 750000,
  "powerUnits": 21,
  "drivers": 20,
  "cargoTypes": [
    "General freight"
  ],
  "hazmat": false,
  "city": "Albion",
  "state": "MI",
  "zip": "49224",
  "usdotAddedDate": "2009-08-26",
  "saferUrl": "https://safer.fmcsa.dot.gov/query.asp?searchtype=ANY&query_type=queryCarrierSnapshot&query_param=USDOT&query_string=1930250"
}
```

The full output also has `phone`, `email`, `companyOfficer`, `address` and `policyNumber`. They are left out of this sample.

---

## How it works

```mermaid
flowchart LR
    A[Lead type, days and filters] --> B[FMCSA insurance filings] --> C[Joined to the FMCSA carrier census] --> D[One row per carrier]
```

---

## Quick start

1. Click **Try for free**.
2. Pick **Upcoming renewals** or **Recent cancellations**.
3. Add **States**, like `TX`, and a **Minimum power units**, like 5.
4. Click **Start**, then export to CSV, JSON, Excel or Google Sheets.

### API

```bash
curl -X POST "https://api.apify.com/v2/acts/Turboextract~trucking-insurance-leads/run-sync-get-dataset-items?token=YOUR_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"leadType":"renewals","renewalFromDays":30,"renewalWithinDays":60,"states":["TX"],"minPowerUnits":5,"maxResults":500}'
```

### Python

```python
from apify_client import ApifyClient

client = ApifyClient("YOUR_TOKEN")
run = client.actor("Turboextract/trucking-insurance-leads").call(run_input={"leadType":"cancellations","cancelledWithinDays":14})
for row in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(row["companyName"], row["phone"], row["insurer"])
```

---

## Input fields

| Field | Default | What it does |
|---|---|---|
| `leadType` | renewals | Upcoming renewals or recent cancellations |
| `renewalFromDays` | 0 | Skip renewals closer than this |
| `renewalWithinDays` | 45 | Policy anniversary in the next N days |
| `cancelledWithinDays` | 14 | Cancelled in the last N days |
| `onlyWithoutActiveFiling` | true | For cancellations, skip carriers already insured again |
| `states` | – | Carrier state codes |
| `minPowerUnits` | 1 | Smallest fleet |
| `maxPowerUnits` | 0 | Largest fleet, 0 for no limit |
| `insurers` | – | Words in the current insurer name |
| `excludeInsurers` | – | Skip these insurers |
| `minCoverage` | 0 | Minimum liability coverage in US dollars |
| `onlyWithEmail` | false | Skip carriers without an email |
| `hazmatOnly` | false | Hazmat carriers only |
| `maxResults` | 50 | Total cap per run |

---

## Pricing

**$0.002 per lead delivered.** 1,000 leads cost $2.

| Option | Cost |
|---|---|
| **Trucking Insurance Leads** | **$2 per 1,000 leads** |
| Paid trucking insurance leads | priced per lead |
| Looking up carriers one by one on FMCSA | hours every week |

---

## Common use cases

- **X-date lists** 30 to 60 days before renewal
- **Win-back calls** to carriers whose policy was cancelled
- **Competitor tracking** by insurer, state and fleet size
- **Carrier checks** before tendering freight
- **Datasets** on trucking insurance for research or AI

---

## Tips for best results

- Set **Renewal from days** to 30 and **Renewal within days** to 60, so you reach carriers before they have quotes.
- The renewal date is an estimate: it is the yearly anniversary of the policy filed with FMCSA. Confirm it on the call.
- Follow the telemarketing and email rules that apply to you, including the Do Not Call list.

---

## Pairs well with

- [New Trucking Companies](https://apify.com/Turboextract/new-trucking-companies): carriers that just got a USDOT number
- [UCC Filings Scraper](https://apify.com/Turboextract/ucc-filings): businesses that just financed equipment
- [Washington New Contractors](https://apify.com/Turboextract/washington-new-contractors): another insurance lead list

---

## FAQ

**Do I need a key?** No. The actor reads FMCSA open data on data.transportation.gov.

**Which carriers are covered?** For-hire carriers that file liability insurance with FMCSA. Private fleets do not file, so they are not included.

**Is the renewal date exact?** No. FMCSA publishes the policy effective date, and most policies renew yearly on that day.

**What does no active filing mean?** FMCSA shows no liability policy in force for that carrier on the day of the run.

**How fresh is the data?** FMCSA updates it daily.

---

## SEO keywords

trucking insurance leads, truck insurance leads, trucking X-date leads, FMCSA insurance data, commercial truck insurance leads, insurance cancellation leads, motor carrier leads, owner operator insurance leads, FMCSA scraper, trucking company list with email

---

## Support

- Actor page: https://apify.com/Turboextract/trucking-insurance-leads
- Issues and questions: open an issue in this repo
- Community Discord: https://discord.gg/8SrXSCpvgj

Built and maintained by [Turboextract](https://apify.com/Turboextract) on the Apify platform.

---

## License

The documentation and examples in this repository are MIT licensed. The actor itself runs on the Apify platform.
