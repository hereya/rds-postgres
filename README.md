# hereya/rds-postgres

A deploy-only PostgreSQL: **does nothing locally** and becomes
[`hereya/aws-rds-postgres`](https://github.com/hereya/aws-rds-postgres) (a single-instance RDS
PostgreSQL) on `hereya deploy`.

Use it when you want RDS in production without a local database coming with it, e.g. to run it
alongside `hereya/postgres` while migrating a project off Aurora. Local development keeps using
whatever other database package the project declares.

## Quick Start

```bash
hereya add hereya/rds-postgres
```

Inputs are forwarded to `hereya/aws-rds-postgres`; put them in
`hereyaconfig/hereyavars/hereya--rds-postgres.yaml`, e.g.:

```yaml
---
profile: production
subnet_ids:
  - subnet-aaaa
  - subnet-bbbb
```

## Outputs

None locally. When deployed: `postgresUrl`, `dbName`, `awsRegion` and `dbInstanceIdentifier`
(see `hereya/aws-rds-postgres`).
