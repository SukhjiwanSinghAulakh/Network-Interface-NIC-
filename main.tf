resource "azurerm_network_interface" "nic" {
  for_each = var.network_interfaces

  name = "${lower(var.environment)}-nic-${each.value.name}"

  location = each.value.location

  resource_group_name = data.azurerm_resource_group.rg[each.key].name

  ip_forwarding_enabled = each.value.ip_forwarding_enabled

  accelerated_networking_enabled = each.value.accelerated_networking_enabled

  dynamic "ip_configuration" {
    for_each = each.value.ip_configurations

    content {
      name = ip_configuration.value.name

      subnet_id = data.azurerm_subnet.subnet[each.key].id

      private_ip_address_allocation = ip_configuration.value.private_ip_address_allocation

      private_ip_address = ip_configuration.value.private_ip_address

      public_ip_address_id = (
        each.value.public_ip_name != null
        ? data.azurerm_public_ip.pip[each.key].id
        : null
      )

      primary = ip_configuration.value.primary
    }
  }

  tags = merge(
    each.value.tags,
    {
      Environment = upper(var.environment)
    }
  )

  timeouts {
    create = each.value.timeouts.create
    read   = each.value.timeouts.read
    update = each.value.timeouts.update
    delete = each.value.timeouts.delete
  }

  lifecycle {
    precondition {
      condition     = length(each.value.ip_configurations) > 0
      error_message = "At least one IP configuration is required."
    }
  }
}
