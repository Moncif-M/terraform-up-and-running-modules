variable "db_admin_password" {
    type = string
    description = "Database Admin Password"
    sensitive = true
}

variable "project_id" {
  type = string
  description = "Google Cloud Service Project ID"
  default = "mouadgcpsandbox-856f"
}

