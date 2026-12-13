"""Trucking Insurance Leads - Python example.

pip install apify-client
export APIFY_TOKEN=your_token
"""
import os

from apify_client import ApifyClient

client = ApifyClient(os.environ["APIFY_TOKEN"])

# Texas fleets of 5 or more trucks renewing in 30 to 60 days
run = client.actor("Turboextract/trucking-insurance-leads").call(run_input={
    "leadType": "renewals",
    "renewalFromDays": 30,
    "renewalWithinDays": 60,
    "states": [
        "TX"
    ],
    "minPowerUnits": 5,
    "maxResults": 500
})

# Stream every item
for item in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(item.get("companyName"), item.get("insurer"), item.get("estimatedRenewalDate"))

# Or fetch one page of items
page = client.dataset(run["defaultDatasetId"]).list_items(limit=100)
print(f"{page.total} items in dataset")
