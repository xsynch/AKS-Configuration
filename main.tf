resource "azurerm_resource_group" "main" {
  location = var.primary_location
  name = "rg-${var.application_name}-${var.environment}"
}

resource "azurerm_kubernetes_cluster" "main" {
  name                         = "aks-${var.application_name}-${var.environment}"
  resource_group_name          = azurerm_resource_group.main.name
  location                     = var.primary_location
  default_node_pool {
    name = "ak-np-${var.application_name}-${var.environment}"
    node_count = 2
    vm_size = "Standard_D2_v2"
  }

  identity {
    type = "SystemAssigned"
  }

    network_profile {
      network_plugin = "azure"
    }
    automatic_upgrade_channel = "none"


  tags = {
    ENV = var.environment
  }
}