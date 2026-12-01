terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.0.1"
    }
  }
  backend "azurerm" {
    resource_group_name = "kp1"
    storage_account_name = "krishn20012027"
    container_name       = "container1"  
    key = "aks.tfstate"
  }
  }


provider "azurerm" {
  features {}
}