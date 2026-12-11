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
  project = "mouadgcpsandbox-856f" 
  region = "europe-west4" 
}

module "webserver-cluser" {
  source = "../../../modules/services/webserver-cluster"
  
  db_remote_state_bucket = "gcs-tfstate-example002"
  db_remote_state_prefix = "prod/data-stores/mysql/"
  cluster_name = "webserver-prod"
}

terraform {
  backend "gcs" {
    bucket = "gcs-tfstate-example002"
    prefix = "stage/services/webserver-cluster"
  }
}
