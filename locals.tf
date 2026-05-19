locals {
  name_prefix    = "${var.project_name}_${var.environment}"
  database_name  = "${local.name_prefix}_DB"
  schema_name    = "RAW"
  warehouse_name = "${local.name_prefix}_WH"
  role_name      = "${local.name_prefix}_ANALYST_ROLE"
}
