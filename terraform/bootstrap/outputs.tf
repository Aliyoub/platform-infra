output "compartment_id" {
  description = "OCID du compartiment de la plateforme (utilisé par les autres configurations)."
  value       = oci_identity_compartment.platform.id
}

output "tfstate_bucket" {
  description = "Bucket qui héberge les états Terraform."
  value       = oci_objectstorage_bucket.tfstate.name
}

output "objectstorage_namespace" {
  description = "Namespace Object Storage du tenancy."
  value       = data.oci_objectstorage_namespace.this.namespace
}
