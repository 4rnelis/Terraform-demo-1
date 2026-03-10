output "resource_group_name" {
  description = "Name of the Azure resource group."
  value       = azurerm_resource_group.rg.name
}

output "vnet_name" {
  description = "Name of the Azure virtual network."
  value       = azurerm_virtual_network.vnet.name
}

output "web_public_ip" {
  description = "Public IP address of the web tier VM."
  value       = azurerm_public_ip.web.ip_address
}

output "web_private_ip" {
  description = "Private IP of the web tier VM."
  value       = azurerm_network_interface.web.private_ip_address
}

output "app_private_ip" {
  description = "Private IP of the application tier VM."
  value       = azurerm_network_interface.app.private_ip_address
}

output "db_private_ip" {
  description = "Private IP of the data tier VM."
  value       = azurerm_network_interface.db.private_ip_address
}
