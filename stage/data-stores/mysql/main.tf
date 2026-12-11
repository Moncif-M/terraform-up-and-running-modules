terraform {
  required_version = ">= 1.5"

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 7.0"
    }
  }
}

provider "google" {
  project = var.project_id
  region  = "europe-west9"
}

module "mysql" {
    source = "../../../modules/data-stores/mysql"

    db_admin_password = var.db_admin_password
    env = "stage"
}
terraform {
  backend "gcs" {
    bucket = "gcs-tfstate-example002"
    prefix = "stage/data-store/mysql"
  }
}
