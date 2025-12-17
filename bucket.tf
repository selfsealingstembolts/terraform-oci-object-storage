resource "oci_objectstorage_bucket" "this" {
  compartment_id = var.compartment_id
  name           = var.bucket.name
  namespace      = data.oci_objectstorage_namespace.this.namespace
  freeform_tags  = var.bucket.freeform_tags
  defined_tags   = var.bucket.defined_tags

  access_type           = coalesce(var.bucket.access_type, "NoPublicAccess")
  auto_tiering          = title(coalesce(var.bucket.auto_tiering, "Disabled"))
  kms_key_id            = var.bucket.kms_key_id
  metadata              = var.bucket.metadata
  object_events_enabled = coalesce(var.bucket.object_events_enabled, false)
  storage_tier          = title(coalesce(var.bucket.storage_tier, "Standard"))
  versioning            = title(coalesce(var.bucket.versioning, "Disabled"))

  dynamic "retention_rules" {
    for_each = var.bucket.retention_rules
    content {
      display_name = retention_rules.value["display_name"]
      duration {
        time_amount = retention_rules.value["duration"]["time_amount"]
        time_unit   = retention_rules.value["duration"]["time_unit"]
      }
      time_rule_locked = retention_rules.value["time_rule_locked"]
    }
  }

  lifecycle {
    precondition {
      condition     = contains(["NoPublicAccess", "ObjectRead", "ObjectReadWithoutList"], coalesce(var.bucket.access_type, "NoPublicAccess"))
      error_message = format("Invalid value for access_type: %s. Acceptable values are 'NoPublicAccess', 'ObjectRead', or 'ObjectReadWithoutList'.", var.bucket.access_type)
    }

    precondition {
      condition     = contains(["Disabled", "InfrequentAccess"], title(coalesce(var.bucket.auto_tiering, "Disabled")))
      error_message = format("Invalid value for auto_tiering: %s. Acceptable values are 'Disabled' or 'InfrequentAccess'.", var.bucket.auto_tiering)
    }

    precondition {
      condition     = contains(["Standard", "Archive"], title(coalesce(var.bucket.storage_tier, "Standard")))
      error_message = format("Invalid value for storage_tier: %s. Acceptable values are 'Standard' or 'Archive'.", var.bucket.storage_tier)
    }

    precondition {
      condition     = contains(["Disabled", "Enabled", "Suspended"], title(coalesce(var.bucket.versioning, "Disabled")))
      error_message = format("Invalid value for versioning: %s. Acceptable values are 'Disabled', 'Enabled', or 'Suspended'.", var.bucket.versioning)
    }

    ignore_changes = [
      freeform_tags, defined_tags, metadata
    ]
  }
}
