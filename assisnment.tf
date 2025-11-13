
#1 resource group

resource"azurerm_resource_group""demo-cpg02-01"{
    name = "rg-demo-cpgo2-01-var"
    location = "south india"
}

#1 virtual network

resource "azurerm_virtual_network" "vnet_05" {
name = "vnet-cpgo2-01-var"
resource_group_name = azurerm_resource_group.demo-cpg02-01.name
location = azurerm_resource_group.demo-cpg02-01.location
address_space = ["10.0.0.0/24"]
private_endpoint_vnet_policies = "Disabled"
}

#2 subnet 
resource "azurerm_subnet" "subnet_05" {
    name = "subnet-cpgo2-01-var"
    resource_group_name = azurerm_resource_group.demo-cpg02-01.name
    virtual_network_name = azurerm_virtual_network.vnet_05.name
    address_prefixes = ["10.0.0.0/26"]
}

