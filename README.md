# Terraform + Snowflake + GitHub Actions Mini Project

This mini project provisions a small Snowflake analytics foundation with Terraform:

- A database named `<PROJECT>_<ENV>_DB`
- A `RAW` schema
- An auto-suspending virtual warehouse
- An analyst account role
- Grants for database usage, schema usage/object creation, and warehouse usage
- A GitHub Actions pipeline for `fmt`, `init`, `validate`, `plan`, and gated `apply`

Snowflake documents the Terraform provider as the IaC workflow for managing Snowflake resources such as warehouses, databases, schemas, roles, and grants. The provider used here is the official `snowflakedb/snowflake` provider, pinned to the current 2.x provider family.

## Project Structure

```text
.
├── .github/workflows/terraform-snowflake.yml
├── .gitignore
├── locals.tf
├── main.tf
├── outputs.tf
├── providers.tf
├── README.md
├── terraform.tfvars.example
├── variables.tf
└── versions.tf
```

## Prerequisites

- Terraform CLI `>= 1.6`
- Snowflake account access
- A Terraform Snowflake service user with an RSA public key configured
- A Snowflake role that can create the database, schema, warehouse, account role, and grants
- GitHub repository secrets for CI/CD

## Local Run

Create a local values file:

```powershell
Copy-Item terraform.tfvars.example terraform.tfvars
```

Edit `terraform.tfvars` with your Snowflake details, then run:

```powershell
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply
```

## GitHub Actions Setup

Add these repository secrets in GitHub:

| Secret | Example |
| --- | --- |
| `SNOWFLAKE_ORGANIZATION_NAME` | `ACME_CORP` |
| `SNOWFLAKE_ACCOUNT_NAME` | `DEV_US_EAST` |
| `SNOWFLAKE_USER` | `TERRAFORM_SVC` |
| `SNOWFLAKE_ROLE` | `ACCOUNTADMIN` or a narrower admin role |
| `SNOWFLAKE_PRIVATE_KEY` | Multi-line RSA private key |

Optional repository variables:

| Variable | Default |
| --- | --- |
| `ENVIRONMENT` | `DEV` |
| `PROJECT_NAME` | `MINI_DEMO` |

## CI/CD Behavior

- Pull requests run format checks, init, validate, and plan.
- Pushes to `main` run the same checks and then apply the saved plan.
- `workflow_dispatch` lets you run the pipeline manually.

For a production setup, move Terraform state to a remote backend such as Terraform Cloud, S3, Azure Storage, or GCS before multiple people start applying changes.

## Useful Snowflake SQL Checks

After apply, you can verify the objects in Snowflake:

```sql
SHOW DATABASES LIKE 'MINI_DEMO_DEV_DB';
SHOW SCHEMAS IN DATABASE MINI_DEMO_DEV_DB;
SHOW WAREHOUSES LIKE 'MINI_DEMO_DEV_WH';
SHOW ROLES LIKE 'MINI_DEMO_DEV_ANALYST_ROLE';
```

## References

- [Snowflake Terraform provider documentation](https://docs.snowflake.com/en/user-guide/terraform)
- [Snowflake provider on Terraform Registry](https://registry.terraform.io/providers/snowflakedb/snowflake/latest/docs)
