---
name: Coding Structure
description: Backend (framework-agnostic feature-module pattern — controller/model/services per feature, routes.ts aggregator, lib/) and frontend (Next.js App Router — app/, components/, lib/, server/actions) directory layout and per-file responsibilities. Load when scaffolding a new project, adding a feature module, or structuring backend or frontend code.
---

# Coding Structure

Follow this layout when structuring backend or frontend code in any Bun +
TypeScript project.

## Backend

Feature-module pattern, **framework-agnostic**. The HTTP framework (Hono,
Elysia, or any other) appears **only** in the controller layer and the entry
wiring — never in services, models, or compute. Swapping Hono ↔ Elysia touches
only the controller layer.

```text
src/
├── index.ts            # entry — create app/server, start listening
├── routes.ts           # aggregates feature routers, mounts at api/v1
└── v1/<feature>/       # one folder per feature/domain
    ├── controller.ts   # HTTP adapter ONLY — routes + request parse + response mapping
    ├── model.ts        # Zod schemas + z.infer types
    ├── compute.ts      # (optional) pure computation, no I/O
    └── services/       # framework-agnostic business logic, one class per file
        ├── foo.service.ts
        └── bar.service.ts
```

- **controller.ts** — thin. Parse the request with `model.ts` schemas, call one
  service, map the result (or a thrown typed error) to the HTTP response. The
  only layer that imports the HTTP framework.
- **model.ts** — validation schemas in Zod; export the schema and its
  `z.infer<typeof schema>` type. Framework-agnostic.
- **services/** — one focused class per file (`foo.service.ts`). Business logic
  only, no HTTP framework imports. Throw typed errors; the controller maps them
  to status codes. Split across files instead of letting a single `service.ts`
  pile up.
- **compute.ts** — optional, pure computation/rollup kept out of services so it
  stays testable in isolation.
- **routes.ts** — aggregate the feature controllers and mount them under the
  `api/v1` prefix, so feature routes use relative paths.
- **index.ts** — entry point. Build the app, apply global middleware, start
  listening.

## Shared code

Applies to both backend and frontend.

- `lib/` — library configuration and wrappers: setting up or wrapping a
  third-party library (`api-client`, prisma/db client, cache, auth client).
  Cross-feature code; nothing here imports a feature module.
- `utils/` — custom global helper functions: pure, cross-cutting helpers you
  wrote (`cn()`, date/string/format helpers).
- `utils/env.ts` — thin env shim. Import `env` from here; never read
  `process.env` directly.
- `prisma/schema/*.prisma` (backend) — numbered schema files: datasource, enums,
  then one per domain.
- `test/unit/` + `test/integration/` (backend) — unit tests for services/compute/
  validators; integration tests for the HTTP layer.

## Frontend

Next.js App Router + React + TypeScript + Tailwind + shadcn/ui + Jotai.

```text
app/(app)/  app/(auth)/  archives/  onboarding/
components/   # per-domain + ui/ + reui/
config/       # navigation, role duties
hooks/
lib/          # library configs & wrappers (api-client, auth/db client setup)
server/       # actions/, auth, api-client
utils/        # custom global helper functions (format, string, date)
```

- Mutations go **only** through Server Actions in `server/actions/` (one file
  per domain). They return a serializable `ActionResult`; never leak raw backend
  responses.
- Use the API client layer (`lib/api-client.ts` browser / `server/api-client.ts`
  server) — no inline fetch of backend paths.
- Client state lives in Jotai atoms under `lib/store/atoms/` (per domain).
- shadcn/ui primitives live in `components/ui/` — reuse, don't re-implement.
- Client validation uses Zod schemas mirroring backend `model.ts`; the backend
  stays authoritative.
