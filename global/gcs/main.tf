terraform {
    required_providers {
        google = {
            source = "hashicorp/google"
            version = "~> 7.0"
        }
    }
}

provider "google" {
  project = var.project_id
  region = "europe-west9"
}

resource "google_storage_bucket" "tfstate" {
   name = "gcs-tfstate-example002"
   location = "EU"

   storage_class = "STANDARD"
   uniform_bucket_level_access = true
   public_access_prevention = "enforced"
   force_destroy = false

   versioning {
     enabled = true
   }
  
   soft_delete_policy {
     retention_duration_seconds = 2592000
   }

   lifecycle {
     prevent_destroy = true
   }

}

terraform {
  backend "gcs" {
    bucket = "gcs-tfstate-example002"
    prefix = "global/gcs/terraform.tfstate"
  }
}
