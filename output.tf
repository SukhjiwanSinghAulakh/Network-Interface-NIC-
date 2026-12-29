output "nic_ids" {
  description = "Network Interface IDs"

  value = {
    for key, nic in azurerm_network_interface.nic :
    key => nic.id
  }
}

output "nic_names" {
  description = "Network Interface names"

  value = {
    for key, nic in azurerm_network_interface.nic :
    key => nic.name
  }
}

output "private_ip_addresses" {
  description = "Private IP addresses"

  value = {
    for key, nic in azurerm_network_interface.nic :
    key => nic.private_ip_address
  }
}