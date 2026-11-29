# Cloud-Based Digital Library

A student portfolio project built with Node.js, Express, MongoDB, and a static HTML frontend. It demonstrates account registration, password hashing, JWT-based API access, catalogue browsing, book detail previews, and a clearly labelled demo-token download flow.

## Local setup (Windows PowerShell)

1. Install Node.js 20 or newer and MongoDB, or use Docker Desktop.
2. In this folder, copy the sample environment file:

   ```powershell
   Copy-Item .env.example .env
   ```

3. Edit `.env`. Set `MONGODB_URI` to your MongoDB connection string and replace `JWT_SECRET` with a unique random secret of at least 32 characters. Keep `.env` private.
4. Install dependencies and start MongoDB, then run:

   ```powershell
   npm ci
   npm start
   ```

5. Open [http://localhost:5000](http://localhost:5000). The API health endpoint is [http://localhost:5000/api/health](http://localhost:5000/api/health).

For a containerized local setup, copy `.env.example` to `.env`, then run `docker compose up --build`.

## Configuration

- `MONGODB_URI`: MongoDB connection string.
- `JWT_SECRET`: unique secret with at least 32 characters.
- `PORT`: API and page port; defaults to `5000`.
- `FRONTEND_ORIGINS`: comma-separated allowed browser origins. For a separate frontend host, set this to that exact HTTPS origin.
- `ENABLE_DEMO_TOKEN_TOP_UP`: set to `true` only for a local demonstration. The demo endpoint adds credits and does not process payments.

The frontend uses the same-origin API by default. If hosting it separately, set the `api-base-url` meta tag in `index.html` to the deployed API origin, with no trailing slash, and configure `FRONTEND_ORIGINS` on the API.

## API routes

| Method | Route | Purpose |
| --- | --- | --- |
| GET | `/api/health` | API and database health |
| GET | `/api/config` | Public demo configuration |
| POST | `/api/register` | Create an account |
| POST | `/api/login` | Obtain a short-lived JWT |
| GET | `/api/me` | Read the signed-in user's demo balance |
| GET | `/api/books` | List books for a signed-in user |
| GET | `/api/books/:id/pdf` | Download an available premium PDF |
| POST | `/api/demo-tokens` | Add demo credits when explicitly enabled |

Protected routes require `Authorization: Bearer <token>`.

## PDF files and sample content

Premium PDF files are not included in this archive. Add only PDFs you own or are licensed to distribute under `pdfs/`, using the filenames referenced by the seeded catalogue. The folder is mounted into the Docker container read-only for local runs.

## Security and deployment notes

- This archive intentionally excludes the repository's tracked `.env`. Rotate any live MongoDB credentials and JWT secret that were ever stored there. Deleting a secret from the latest version does not remove it from Git history.
- Use a separate, unique `JWT_SECRET` for each environment. Do not commit `.env`.
- The browser stores the short-lived JWT in local storage for this demo. A production service should consider an HttpOnly, Secure, SameSite cookie session and add rate limiting.
- The token top-up endpoint is a demo mechanic, not a payment system. Keep it disabled outside local demos.
- The current PDF storage is local-folder based. A cloud portfolio extension could move licensed PDFs to private object storage and issue short-lived signed download URLs.

## Useful commands

- `npm start`: run the server.
- `npm run dev`: run with nodemon.
- `npm run check`: syntax-check the server file.
