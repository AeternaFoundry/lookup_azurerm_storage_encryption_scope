variable "storage_encryption_scope_lookup" {
  description = <<EOT
Map of storage_encryption_scope_lookup, attributes below
Required:
    - name
    - storage_account_id
EOT

  type = map(object({
    name               = string
    storage_account_id = string
  }))
  validation {
    condition = alltrue([
      for k, v in var.storage_encryption_scope_lookup : (
        can(regex("^[0-9a-zA-Z]{4,63}$", v.name))
      )
    ])
    error_message = "must be alphanumeric, and between 4 to 63 characters"
  }
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

