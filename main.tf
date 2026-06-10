terraform {
   required_version = ">= 1.6"

    required_providers {
        azurerm = {
        source = "hashicorp/azurerm"
        version = "~> 4.0"
        }
    }
}

provider "azurerm" {
    subscription_id = "use-your-subscription_id"
      resource_provider_registrations = "core"
    features {}
}

# Create a resource group
resource "azurerm_resource_group" "rg" {
  name     = var.resourceGroupName
  location = var.location
}

#creating storage account
resource "azurerm_storage_account" "storage" {
  name                     = var.storageAccountName
  resource_group_name      = azurerm_resource_group.rg.name
  location                 = azurerm_resource_group.rg.location
  account_tier             = "Standard"
  account_replication_type = "LRS"

  static_website {
    index_document = "index.html"
  }

  tags = {
    environment = "staging"
  }
}

#blob storage for storing the data in azurerm
resource "azurerm_storage_blob" "index" {
  name                   = "index.html"
  storage_account_name   = azurerm_storage_account.storage.name
  storage_container_name = "$web"
  type                   = "Block"
  source                 = "./website/index.html"
  content_type = "text/html"
}