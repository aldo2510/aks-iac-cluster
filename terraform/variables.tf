variable "location" {
  description = "Región de Azure para el laboratorio."
  type        = string
  validation {
    condition     = length(trimspace(var.location)) > 0
    error_message = "La región no puede estar vacía."
  }
}

variable "resource_group_name" {
  description = "Nombre del grupo de recursos del laboratorio."
  type        = string
  validation {
    condition     = can(regex("^[a-zA-Z0-9._()-]{1,89}[a-zA-Z0-9_()-]$", var.resource_group_name))
    error_message = "El nombre del grupo debe tener entre 2 y 90 caracteres válidos y no terminar en punto."
  }
}

variable "cluster_name" {
  description = "Nombre del clúster AKS."
  type        = string
  validation {
    condition     = can(regex("^[a-zA-Z0-9][a-zA-Z0-9-]{0,52}[a-zA-Z0-9]$", var.cluster_name))
    error_message = "El nombre debe tener entre 2 y 54 caracteres alfanuméricos o guiones, y comenzar y terminar con una letra o un número."
  }
}

variable "kubernetes_version" {
  description = "Versión de Kubernetes disponible en la región y compatible con Azure Linux."
  type        = string
  validation {
    condition     = can(regex("^[0-9]+\\.[0-9]+\\.[0-9]+$", var.kubernetes_version))
    error_message = "Indica una versión completa, por ejemplo 1.36.5."
  }
}

variable "node_count" {
  description = "Número de nodos del único pool de sistema."
  type        = number
  validation {
    condition     = var.node_count >= 1 && var.node_count <= 100 && floor(var.node_count) == var.node_count
    error_message = "El número de nodos debe ser un entero entre 1 y 100."
  }
}

variable "vm_size" {
  description = "Tamaño de las máquinas virtuales del pool de sistema."
  type        = string
  validation {
    condition     = length(trimspace(var.vm_size)) > 0
    error_message = "El tamaño de VM no puede estar vacío."
  }
}

variable "vnet_address_space" {
  description = "Bloque IPv4 CIDR de la red virtual."
  type        = string
  validation {
    condition     = can(cidrnetmask(var.vnet_address_space))
    error_message = "La red virtual debe usar un CIDR IPv4 válido."
  }
}

variable "subnet_address_prefix" {
  description = "Bloque IPv4 CIDR de la subnet de AKS, contenido en la red virtual."
  type        = string
  validation {
    condition     = can(cidrnetmask(var.subnet_address_prefix))
    error_message = "La subnet debe usar un CIDR IPv4 válido."
  }
}
