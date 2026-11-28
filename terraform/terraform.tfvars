location              = "eastus"
resource_group_name   = "rg-aks-lab"
cluster_name          = "aks-azurelinux-lab"
kubernetes_version    = "1.36.5"
node_count            = 1
vm_size               = "Standard_D2s_v5"
vnet_address_space    = "10.20.0.0/16"
subnet_address_prefix = "10.20.0.0/22"
