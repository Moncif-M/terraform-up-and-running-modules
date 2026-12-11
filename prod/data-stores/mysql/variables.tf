variable "db_admin_password" {
  type        = string
  description = "Administrator password for Azure MySQL Flexible Server"
  sensitive   = true
}

variable "project_id" {
  type = string
  description = "Google Cloud Service Project ID"
  default = "mouadgcpsandbox-856f"
}
