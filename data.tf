data "azurerm_resource_group" "rg" {
  for_each = var.network_interfaces

  name = each.value.resource_group_name
}

data "azurerm_subnet" "subnet" {
  for_each = var.network_interfaces

  name = each.value.subnet_name

  virtual_network_name = each.value.virtual_network_name

  resource_group_name = data.azurerm_resource_group.rg[each.key].name
}

data "azurerm_public_ip" "pip" {
  for_each = {
    for key, value in var.network_interfaces :
    key => value if value.public_ip_name != null
  }

  name = each.value.public_ip_name

  resource_group_name = data.azurerm_resource_group.rg[each.key].name
}