variable "app_configuration_key_lookup" {
  description = <<EOT
Map of app_configuration_key_lookup, attributes below
Required:
    - configuration_store_id
    - key
Optional:
    - label
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    configuration_store_id = string
    key                    = string
    label                  = optional(string)
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.app_configuration_key_lookup : (
        can(regex("^(/[^/]+/[^/]+)+$", v.configuration_store_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.app_configuration_key_lookup : (
        length(trimspace(v.key)) > 0
      )
    ])
    error_message = "must not be empty or only whitespace"
  }
}

