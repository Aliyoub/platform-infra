variable "region" {
  description = "Région OCI (région d'origine du tenancy)."
  type        = string
  default     = "eu-paris-1"
}

variable "oci_profile" {
  description = "Profil de ~/.oci/config contenant le jeton de session."
  type        = string
  default     = "platform"
}

variable "tenancy_ocid" {
  description = "OCID du tenancy (compartiment racine)."
  type        = string

  validation {
    condition     = startswith(var.tenancy_ocid, "ocid1.tenancy.")
    error_message = "tenancy_ocid doit commencer par 'ocid1.tenancy.'."
  }
}

variable "compartment_name" {
  description = "Nom du compartiment qui contiendra toute la plateforme."
  type        = string
  default     = "platform"
}

variable "a1_max_ocpus" {
  description = "Plafond d'OCPU ARM (A1) pour tout le tenancy."
  type        = number
  default     = 2

  validation {
    condition     = var.a1_max_ocpus >= 1 && var.a1_max_ocpus <= 2
    error_message = "La part Always Free est de 2 OCPU A1 au maximum."
  }
}

variable "a1_max_memory_gb" {
  description = "Plafond de mémoire ARM (A1), en Go, pour tout le tenancy."
  type        = number
  default     = 12

  validation {
    condition     = var.a1_max_memory_gb >= 1 && var.a1_max_memory_gb <= 12
    error_message = "La part Always Free est de 12 Go de mémoire A1 au maximum."
  }
}

variable "budget_alert_emails" {
  description = "Destinataires des alertes de budget (séparés par des virgules)."
  type        = string
}
