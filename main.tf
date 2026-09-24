# Intentionally empty: this package provisions nothing locally, so `hereya up` and
# `hereya flow up` never create an RDS instance. On `hereya deploy` Hereya swaps it
# for hereya/aws-rds-postgres (see onDeploy in hereyarc.yaml).
terraform {}
