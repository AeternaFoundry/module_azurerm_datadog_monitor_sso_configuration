variable "datadog_monitor_sso_configurations" {
  description = <<EOT
Map of datadog_monitor_sso_configurations, attributes below
Required:
    - datadog_monitor_id
    - enterprise_application_id
    - single_sign_on
Optional:
    - name
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    datadog_monitor_id        = string
    enterprise_application_id = string
    single_sign_on            = string
    name                      = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.datadog_monitor_sso_configurations : (
        can(regex("^(/[^/]+/[^/]+)+$", v.datadog_monitor_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.datadog_monitor_sso_configurations : (
        can(regex("^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$", v.enterprise_application_id))
      )
    ])
    error_message = "must be a valid UUID"
  }
  validation {
    condition = alltrue([
      for k, v in var.datadog_monitor_sso_configurations : (
        contains(["Disable", "Enable", "Existing", "Initial"], v.single_sign_on)
      )
    ])
    error_message = "must be one of: \"Disable\", \"Enable\", \"Existing\", \"Initial\""
  }
}

