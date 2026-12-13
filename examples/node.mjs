// Trucking Insurance Leads - Node.js example
// npm install apify-client
// APIFY_TOKEN=your_token node node.mjs
import { ApifyClient } from 'apify-client';

const client = new ApifyClient({ token: process.env.APIFY_TOKEN });

// Carriers that lost coverage in the last 14 days
const run = await client.actor('Turboextract/trucking-insurance-leads').call({
    "leadType": "cancellations",
    "cancelledWithinDays": 14,
    "maxResults": 200
});

const { items } = await client.dataset(run.defaultDatasetId).listItems();
for (const item of items) {
    console.log(item.companyName, item.insurer, item.estimatedRenewalDate);
}
