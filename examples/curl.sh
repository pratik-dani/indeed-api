#!/usr/bin/env bash
# Every Indeed endpoint with example parameters. Each successful call costs 1 credit.
# Travel dates were set when this file was generated: move them forward if they have passed.
#
#   export API_KEY=sk_live_...
#   bash examples/curl.sh

set -euo pipefail

# Autocomplete
curl -s "https://api.perceptlayer.com/v1/indeed/autocomplete?q=software&country=US" -H "X-API-Key: $API_KEY"

# Companies Jobs
curl -s "https://api.perceptlayer.com/v1/indeed/companies-jobs?company=Google&country=US" -H "X-API-Key: $API_KEY"

# Companies Profile
curl -s "https://api.perceptlayer.com/v1/indeed/companies-profile?company=Google&country=US" -H "X-API-Key: $API_KEY"

# Companies Reviews
curl -s "https://api.perceptlayer.com/v1/indeed/companies-reviews?company=Google&country=US" -H "X-API-Key: $API_KEY"

# Companies Salaries
curl -s "https://api.perceptlayer.com/v1/indeed/companies-salaries?company=Google&country=US" -H "X-API-Key: $API_KEY"

# Companies Search
curl -s "https://api.perceptlayer.com/v1/indeed/companies-search?q=Google&country=US" -H "X-API-Key: $API_KEY"

# Jobs
curl -s "https://api.perceptlayer.com/v1/indeed/jobs?query=software+engineer&location=Berlin&country=DE&job_type=full_time&limit=20" -H "X-API-Key: $API_KEY"

# Jobs Details
curl -s "https://api.perceptlayer.com/v1/indeed/jobs-details?job_key=ad893a0771f93fff&country=US" -H "X-API-Key: $API_KEY"

# Salaries Estimate
curl -s "https://api.perceptlayer.com/v1/indeed/salaries-estimate?title=Software+Engineer&location=New+York%2C+NY&country=US" -H "X-API-Key: $API_KEY"
