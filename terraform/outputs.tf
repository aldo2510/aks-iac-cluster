output "cluster_name" {
  description = "Nombre del clúster AKS."
  value       = azurerm_kubernetes_cluster.lab.name
}

output "resource_group_name" {
  description = "Grupo de recursos del clúster."
  value       = azurerm_resource_group.lab.name
}

output "get_credentials_command" {
  description = "Comando para obtener credenciales de usuario, tras iniciar sesión en Azure CLI."
  value       = "az aks get-credentials --resource-group ${azurerm_resource_group.lab.name} --name ${azurerm_kubernetes_cluster.lab.name}"
}
