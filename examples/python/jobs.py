"""Indeed API: jobs (/v1/indeed/jobs).

    pip install requests
    API_KEY=sk_live_... python jobs.py
"""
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
