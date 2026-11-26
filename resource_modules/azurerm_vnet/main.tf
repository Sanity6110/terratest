resource "azurerm_virtual_network" "virtualnetwork" {
  resource_group_name = var.rg_name
  location            = var.location

  name          = var.vnet_name
  address_space = var.vnet_address_space
  dns_servers   = var.vnet_dns_servers == [""] ? null : var.vnet_dns_servers

  lifecycle {
    ignore_changes = [
      tags
    ]
  }
}

module "vnet_flow_logs" { # Create network watcher and logs
  source   = "../vnet_flow_logs"
  for_each = (!try(var.is_secondary_network, false) && try(var.enable_flow_logs, false)) ? toset(["this"]) : toset([])

  rg_name                  = var.rg_name
  location                 = var.location
  vnet_name                = var.vnet_name
  target_resource_id       = azurerm_virtual_network.virtualnetwork.id
  enable_flow_logs         = var.enable_flow_logs
  flowlog_retention_days   = var.flowlog_retention_days
  kentik_storageaccount_id = var.kentik_storageaccount_id

  depends_on = [
    azurerm_virtual_network.virtualnetwork
  ]
}


module "vnet_flow_logs_data" { # Lookup network watcher using data and enable logs
  source   = "../vnet_flow_logs_data"
  for_each = (try(var.is_secondary_network, false) && try(var.enable_flow_logs, false)) ? toset(["this"]) : toset([])

  rg_name                  = var.rg_name
  location                 = var.location
  vnet_name                = var.vnet_name
  target_resource_id       = azurerm_virtual_network.virtualnetwork.id
  enable_flow_logs         = var.enable_flow_logs
  flowlog_retention_days   = var.flowlog_retention_days
  kentik_storageaccount_id = var.kentik_storageaccount_id

  depends_on = [
    azurerm_virtual_network.virtualnetwork
  ]
}


output "vnet_id" {
  description = "Virtual Network ID"
  value       = azurerm_virtual_network.virtualnetwork.id
}

output "vnet_name" {
  description = "Virtual Network Name"
  value       = azurerm_virtual_network.virtualnetwork.name
}

output "vnet_address_space" {
  description = "Virtual Network Address Space"
  value       = azurerm_virtual_network.virtualnetwork.address_space
}

output "vnet_resource_group_name" {
  description = "Virtual Network Resource Group"
  value       = azurerm_virtual_network.virtualnetwork.resource_group_name
}

output "vnet_location" {
  description = "Virtual Network Location"
  value       = azurerm_virtual_network.virtualnetwork.location
}


