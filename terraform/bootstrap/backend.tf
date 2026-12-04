# État stocké dans OCI Object Storage (backend natif : verrouillage + versionnage du bucket).
# Les blocs backend n'acceptent pas de variables : valeurs écrites en dur.
terraform {
  backend "oci" {
    bucket              = "platform-tfstate"
    namespace           = "axnoccp4xe7t"
    key                 = "bootstrap/terraform.tfstate"
    region              = "eu-paris-1"
    auth                = "SecurityToken"
    config_file_profile = "platform"
  }
}
