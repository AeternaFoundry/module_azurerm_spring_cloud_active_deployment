variable "spring_cloud_active_deployments" {
  description = <<EOT
Map of spring_cloud_active_deployments, attributes below
Required:
    - deployment_name
    - spring_cloud_app_id
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    deployment_name     = string
    spring_cloud_app_id = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.spring_cloud_active_deployments : (
        can(regex("^([a-z])([a-z\\d-]{2,30})([a-z\\d])$", v.deployment_name))
      )
    ])
    error_message = "must begin with a letter, end with a letter or number, contain only lowercase letters, numbers and hyphens. The value must be between 4 and 32 characters long"
  }
  # Note: 1 additional provider-side validator is enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

