terraform {
  # 1.12+ : backend natif "oci" (état dans Object Storage, verrouillage, jetons de session)
  required_version = ">= 1.12"

  required_providers {
    oci = {
      source  = "oracle/oci"
      version = ">= 7.0"
    }
  }
}

# Authentification par jeton de session : aucune clé d'API.
# Session à ouvrir avant usage : oci session authenticate --region eu-paris-1 --profile-name platform
provider "oci" {
  auth                = "SecurityToken"
  config_file_profile = var.oci_profile
  region              = var.region
}
