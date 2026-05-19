resource "snowflake_database" "analytics" {
  name    = local.database_name
  comment = "Mini Terraform Snowflake project database for ${var.environment}."
}

resource "snowflake_schema" "raw" {
  database = snowflake_database.analytics.name
  name     = local.schema_name
  comment  = "Landing schema managed by Terraform."
}

resource "snowflake_warehouse" "transform" {
  name                = local.warehouse_name
  comment             = "Compute warehouse managed by Terraform."
  warehouse_size      = var.warehouse_size
  auto_suspend        = var.auto_suspend_seconds
  auto_resume         = true
  initially_suspended = true
}

resource "snowflake_account_role" "analyst" {
  name    = local.role_name
  comment = "Read/write role for the ${local.database_name}.${local.schema_name} mini project schema."
}

resource "snowflake_grant_privileges_to_account_role" "database_usage" {
  account_role_name = snowflake_account_role.analyst.name
  privileges        = ["USAGE"]

  on_account_object {
    object_type = "DATABASE"
    object_name = snowflake_database.analytics.name
  }
}

resource "snowflake_grant_privileges_to_account_role" "schema_usage" {
  account_role_name = snowflake_account_role.analyst.name
  privileges        = ["USAGE", "CREATE TABLE", "CREATE VIEW", "CREATE STAGE"]

  on_schema {
    schema_name = snowflake_schema.raw.fully_qualified_name
  }
}

resource "snowflake_grant_privileges_to_account_role" "warehouse_usage" {
  account_role_name = snowflake_account_role.analyst.name
  privileges        = ["USAGE", "OPERATE"]

  on_account_object {
    object_type = "WAREHOUSE"
    object_name = snowflake_warehouse.transform.name
  }
}
