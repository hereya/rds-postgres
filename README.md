# hereya/rds-postgres

PostgreSQL that runs **in Docker locally** and becomes
[`hereya/aws-rds-postgres`](https://github.com/hereya/aws-rds-postgres) (a single-instance RDS
PostgreSQL) on `hereya deploy`.

Locally it is identical to [`hereya/postgres`](https://github.com/hereya/postgres): same
variables, same outputs, same default image. A project can therefore swap `hereya/postgres` for
`hereya/rds-postgres` and keep its local `data_path`.

## Quick Start

```bash
hereya add hereya/rds-postgres
```

Put inputs in `hereyaconfig/hereyavars/hereya--rds-postgres.yaml`, one document per profile.
Local profiles take the Docker variables; the `production` profile is forwarded to
`hereya/aws-rds-postgres`:

```yaml
---
profile: dev
data_path: ~/dev/postgres/data/myappdev
dbname: myappdev
---
profile: production
subnet_ids:
  - subnet-aaaa
  - subnet-bbbb
```

## Local variables

| Name | Default | Description |
|------|---------|-------------|
| `port` | random | Host port mapped to 5432 |
| `network_mode` | `bridge` | Docker network mode (`host` in CI) |
| `persist_data` | `true` | Bind-mount the data directory on the host |
| `data_path` | `./<dbname>` | Host path for the data directory |
| `docker_image` | `novopattern/postgres:14.9-alpine-pgvector` | PostgreSQL image. The data directory is tied to its major version |
| `dbname` | random | Fixed database name (also used as user and password) |
| `disable_network_advanced` | `false` | Do not attach the container to the Hereya Docker network |

## Outputs

- **Locally:** `POSTGRES_URL`, `POSTGRES_ROOT_URL`, `HEREYA_DOCKER_POSTGRES_URL`,
  `HEREYA_DOCKER_POSTGRES_ROOT_URL`, `DBNAME`.
- **When deployed:** `postgresUrl`, `dbName`, `awsRegion`, `dbInstanceIdentifier` (see
  `hereya/aws-rds-postgres`). The deployed URL is deliberately not named `POSTGRES_URL`; the
  consuming app maps `postgresUrl` itself.

## Upgrading from 0.1.x

0.1.x did nothing locally. With 0.2.0, `hereya up` starts a PostgreSQL container. If the project
also declares `hereya/postgres` with the same `data_path`, remove `hereya/postgres` in the same
change: two containers must never share a data directory.
