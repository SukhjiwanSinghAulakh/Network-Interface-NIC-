variable "environment" {
  description = "Deployment environment"
  type        = string

  validation {
    condition = contains(
      ["dev", "uat", "prod"],
      lower(var.environment)
    )

    error_message = "Environment must be dev, uat, or prod."
  }
}

variable "network_interfaces" {
  description = "Azure Network Interface configuration"

  type = map(object({

    name                = string
    resource_group_name = string
    virtual_network_name = string
    subnet_name         = string

    public_ip_name = optional(string)

    ip_forwarding_enabled            = optional(bool, false)
    accelerated_networking_enabled   = optional(bool, false)

    ip_configurations = list(object({
      name                          = string
      private_ip_address_allocation = optional(string, "Dynamic")
      private_ip_address            = optional(string)
      primary                       = optional(bool, true)
    }))

    tags = optional(map(string), {})

    prevent_destroy = optional(bool, false)

    timeouts = optional(object({
      create = optional(string, "90m")
      read   = optional(string, "5m")
      update = optional(string, "90m")
      delete = optional(string, "90m")
    }), {})
  }))
}