variable "mssql_managed_instance_transparent_data_encryptions" {
  description = <<EOT
Map of mssql_managed_instance_transparent_data_encryptions, attributes below
Required:
    - managed_instance_id
Optional:
    - auto_rotation_enabled
    - key_vault_key_id
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    managed_instance_id   = string
    auto_rotation_enabled = optional(bool)
    key_vault_key_id      = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  # Note: 3 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

