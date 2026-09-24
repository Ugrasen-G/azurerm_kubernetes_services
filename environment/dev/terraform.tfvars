rg-aks = {
  rg1 = {
    name       = "rg-kubernetes"
    location   = "centralindia"
    managed_by = "terraform"
    tags = {
      eanvironment = "dev"
    }
  }
}

acr = {
  containers2026 = {
    location            = "centralindia"
    resource_group_name = "rg-kubernetes"
    sku                 = "Basic"
    admin_enabled       = false

  }
}

aks = {
  aks1 = {
    name                = "micro-aks1"
    pool_name           = "default"
    location            = "centralindia"
    resource_group_name = "rg-kubernetes"
    dns_prefix          = "exampleaks1"
    node_count          = 1
    vm_size             = "Standard_D2s_v5"
  }

}