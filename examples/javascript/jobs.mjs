// Indeed API: jobs (/v1/indeed/jobs).
// Node.js 18+:  API_KEY=sk_live_... node jobs.mjs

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
