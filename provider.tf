terraform {
  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
      version = "4.52.0"
    }
  }
}

provider "azurerm" {
  # confirguration options
  features {
}
 subscription_id = "8b1ead0c-ff96-43a2-aef3-06c9b8478c82"
}


