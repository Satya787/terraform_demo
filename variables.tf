variable "snowflake_organization_name" {
  description = "Snowflake organization name, for example ACME_CORP."
  type        = string
  sensitive   = true
}

variable "snowflake_account_name" {
  description = "Snowflake account name, for example DEV_US_EAST."
  type        = string
  sensitive   = true
}

variable "snowflake_user" {
  description = "Snowflake service user used by Terraform."
  type        = string
  sensitive   = true
}

variable "snowflake_role" {
  description = "Snowflake role used by Terraform to create objects."
  type        = string
  default     = "ACCOUNTADMIN"
}

variable "snowflake_private_key" {
  description = "RSA private key for key-pair authentication. Store it in GitHub Actions secrets as a multi-line value."
  type        = string
  sensitive   = true
}

variable "environment" {
  description = "Short environment name used in Snowflake object names."
  type        = string
  default     = "DEV"

  validation {
    condition     = can(regex("^[A-Z0-9_]+$", var.environment))
    error_message = "Use uppercase letters, numbers, and underscores only."
  }
}

variable "project_name" {
  description = "Project prefix used in Snowflake object names."
  type        = string
  default     = "MINI_DEMO"

  validation {
    condition     = can(regex("^[A-Z0-9_]+$", var.project_name))
    error_message = "Use uppercase letters, numbers, and underscores only."
  }
}

variable "warehouse_size" {
  description = "Snowflake virtual warehouse size."
  type        = string
  default     = "XSMALL"

  validation {
    condition = contains([
      "XSMALL",
      "SMALL",
      "MEDIUM",
      "LARGE",
      "XLARGE",
      "XXLARGE",
      "XXXLARGE",
      "X4LARGE",
      "X5LARGE",
      "X6LARGE"
    ], var.warehouse_size)
    error_message = "Use a valid Snowflake warehouse size."
  }
}

variable "auto_suspend_seconds" {
  description = "Seconds of warehouse inactivity before auto-suspend."
  type        = number
  default     = 60
}
