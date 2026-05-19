output "database_name" {
  description = "Snowflake database created by Terraform."
  value       = snowflake_database.analytics.name
}

output "schema_name" {
  description = "Snowflake schema created by Terraform."
  value       = snowflake_schema.raw.fully_qualified_name
}

output "warehouse_name" {
  description = "Snowflake warehouse created by Terraform."
  value       = snowflake_warehouse.transform.name
}

output "analyst_role_name" {
  description = "Snowflake role granted access to the mini project objects."
  value       = snowflake_account_role.analyst.name
}
