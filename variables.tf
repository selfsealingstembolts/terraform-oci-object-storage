variable "compartment_id" {
  type        = string
  description = "The OCID of the comparment to create resources in."
  default     = null
}

variable "bucket" {
  type = object({
    name                  = string
    freeform_tags         = optional(map(any), {})
    defined_tags          = optional(map(any), {})
    access_type           = optional(string)
    auto_tiering          = optional(string)
    kms_key_id            = optional(string)
    metadata              = optional(map(any), {})
    object_events_enabled = optional(bool)
    storage_tier          = optional(string)
    versioning            = optional(string)
    retention_rules = optional(map(object({
      display_name = string
      duration = object({
        time_amount = number
        time_unit   = string
      })
      time_rule_locked = optional(string)
    })), {})
  })
  description = "The object containing the configuration for a bucket."
  default     = null
}
