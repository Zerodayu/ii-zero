---
name: Env Files
description: Environment variable handling — Zod-validated at import via a utils/env.ts shim (never read process.env directly), env files at repo root, dotenvx encryption recommended but not required. Load when adding or modifying env vars or env files.
---

# Env Files

Follow this when adding or changing environment variables or env files.

## Ask first

Ask the user whether to use dotenvx (encrypted env files) or plain env files.
Recommend dotenvx for anything with secrets — it is recommended, not required.

## Shared (both paths)

- Validate env vars with Zod at import, so a missing var fails fast at startup —
  never at request time.
- Expose a single `utils/env.ts` shim exporting `env`. Import `env` from there;
  never read `process.env` directly in app code.
- Gitignore the env files. Never commit secrets.

`utils/env.ts`:

```ts
import { z } from "zod";

const envSchema = z.object({
  DATABASE_URL: z.string().min(1),
  BETTER_AUTH_SECRET: z.string().min(1),
  PORT: z.coerce.number().default(8080),
  // NOTE: optional — .optional() so an unset var doesn't fail startup
  SENTRY_DSN: z.string().optional(),
});

// NOTE: .parse throws at import, so a missing var fails fast at startup —
// never at request time.
export const env = envSchema.parse(process.env);
```

Usage: `import { env } from "@/utils/env"` — never `process.env` directly.

## With dotenvx (recommended)

- `.env.local` (dev) and `.env.prod` (prod) are dotenvx-encrypted, at the repo
  root.
- Private keys live in a gitignored `.env.keys` — never commit it.
- Scripts wrap dotenvx: `dotenvx run -f <file> -- <cmd>`.
- Edit a var in place with `dotenvx set KEY=value -f .env.local` (re-encrypts).

## Without dotenvx (plain)

- Plain `.env` (gitignored), loaded by the runtime/framework (Bun auto-loads, or
  the framework loader) into `process.env`.
- Still validate with the same `utils/env.ts` Zod shim above — dotenvx only
  changes how the values reach `process.env`, not the schema.
- No `.env.keys`, no encryption step.
