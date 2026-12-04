# --- Compartiment dédié ----------------------------------------------------
resource "oci_identity_compartment" "platform" {
  compartment_id = var.tenancy_ocid
  name           = var.compartment_name
  description    = "Plateforme k3s GitOps (gérée par Terraform - platform-infra)"
  enable_delete  = true # permet terraform destroy (la suppression prend quelques minutes)
}

# --- Bucket d'état Terraform ------------------------------------------------
data "oci_objectstorage_namespace" "this" {
  compartment_id = var.tenancy_ocid
}

resource "oci_objectstorage_bucket" "tfstate" {
  compartment_id = oci_identity_compartment.platform.id
  namespace      = data.oci_objectstorage_namespace.this.namespace
  name           = "platform-tfstate"
  access_type    = "NoPublicAccess"
  storage_tier   = "Standard"
  versioning     = "Enabled" # retour arrière possible en cas d'état corrompu ou supprimé
}

# --- Quota : rester dans la part Always Free --------------------------------
resource "oci_limits_quota" "a1_always_free" {
  compartment_id = var.tenancy_ocid
  name           = "a1-always-free"
  description    = "Plafonne les instances ARM A1 a la part Always Free"
  statements = [
    "set compute-core quota standard-a1-core-count to ${var.a1_max_ocpus} in tenancy",
    "set compute-memory quota standard-a1-memory-count to ${var.a1_max_memory_gb} in tenancy",
  ]
}

# --- Budget : alerte dès le premier centime ---------------------------------
resource "oci_budget_budget" "platform" {
  compartment_id = var.tenancy_ocid
  display_name   = "platform-budget"
  description    = "Budget de garde : la plateforme doit rester a 0 EUR de consommation cloud"
  amount         = 1
  reset_period   = "MONTHLY"
  target_type    = "COMPARTMENT"
  targets        = [var.tenancy_ocid]
}

resource "oci_budget_alert_rule" "actual" {
  budget_id      = oci_budget_budget.platform.id
  display_name   = "depense-reelle"
  type           = "ACTUAL"
  threshold      = 1 # 1 % de 1 EUR, soit 0,01 EUR réellement consommé
  threshold_type = "PERCENTAGE"
  recipients     = var.budget_alert_emails
  message        = "Consommation detectee sur le tenancy de la plateforme : verifier immediatement."
}

resource "oci_budget_alert_rule" "forecast" {
  budget_id      = oci_budget_budget.platform.id
  display_name   = "depense-prevue"
  type           = "FORECAST"
  threshold      = 100
  threshold_type = "PERCENTAGE"
  recipients     = var.budget_alert_emails
  message        = "La prevision de consommation du mois atteint 1 EUR."
}
