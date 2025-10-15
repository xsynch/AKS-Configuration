terraform {
  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
      version = "~> 4.48.0"
    }
  }
  cloud {
    organization = "tfe-jstrickland-dev"
    workspaces {
      name = "ws-aks-demo-dev"
    }
  }
}

provider "azurerm" {
  features {
 
  }
}