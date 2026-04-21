terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.69.0"
    }
  }
 backend "azurerm" {
    resource_group_name = "tfstate-rg"
    storage_account_name = "tfstate3435"
    container_name = "tfstate"
    key = "prod.terraform.tfstate"
  }
}

provider "azurerm" {
  features{}
}