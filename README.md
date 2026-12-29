# hn-reader

A simple interface for reading the top 10 daily Hacker News articles from [Hacker News Daily](https://www.daemonology.net/hn-daily/). Helps you keep track of what you have vs have not read.

<img width="533" height="328" alt="Screenshot of main UI" src="https://github.com/user-attachments/assets/2a72f4f4-f0d2-42fb-bcdb-b2a687680495" />

## Running:

Requires Go 1.26 or newer.

> go run main.go

## Deploying

```
docker build -t hn-reader .
docker compose up -d
```

Verify that `~/volumes/hn-reader/db` is created on the host.
