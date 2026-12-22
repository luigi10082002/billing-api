# Billing API

A REST API for billing: companies register their customers, create charges and receive payments by boleto or PIX. Built with Node.js and TypeScript as a portfolio project.

> **Status:** milestone 1 of 7 (project skeleton). The API currently exposes only a health check.

## Stack

- Node.js 24 and TypeScript
- Fastify
- PostgreSQL 18
- Vitest
- ESLint and Prettier
- Docker and Docker Compose
- GitHub Actions

## Running

### With Docker

```bash
docker compose up --build
```

This starts the API and a PostgreSQL database. The API waits until the database is healthy.

### Locally

Requires Node.js 24.

```bash
npm install
npm run dev
```

Then check that it is running:

```bash
curl http://localhost:3000/health
# {"status":"ok"}
```

The port defaults to `3000` and can be changed with the `PORT` environment variable.

### Production build

```bash
npm run build
npm start
```

## Tests

```bash
npm test
```

Other checks, the same ones the CI runs on every push:

```bash
npm run lint
npm run format:check
npm run build
```

## Next steps

| Milestone | Goal                                                 |
| --------- | ---------------------------------------------------- |
| M2        | Database: tenants, users, customers and charges      |
| M3        | Authentication with JWT, isolated by tenant          |
| M4        | Charges with interest and late fees, stored in cents |
| M5        | Payment webhook with idempotency and HMAC signature  |
| M6        | Notification queue with retry and dead-letter        |
| M7        | API documentation, deploy and architecture decisions |
