terraform {
  required_providers {
    digitalocean = {
      source  = "digitalocean/digitalocean"
      version = "~> 2.0"
    }
  }
}

provider "digitalocean" {
  token             = var.do_token
  spaces_access_id  = var.spaces_access_id
  spaces_secret_key = var.spaces_secret_key
}

variable "do_token" {
  description = "DigitalOcean API Token"
  type        = string
  sensitive   = true
}

variable "spaces_access_id" {
  description = "DigitalOcean Spaces Access ID"
  type        = string
  sensitive   = true
}

variable "spaces_secret_key" {
  description = "DigitalOcean Spaces Secret Key"
  type        = string
  sensitive   = true
}

# Import your existing cluster as a resource
resource "digitalocean_kubernetes_cluster" "existing" {
  name    = var.cluster_name
  region  = var.cluster_region
  version = var.cluster_version

  node_pool {
    name       = var.node_pool_name
    size       = var.node_size
    node_count = var.node_count
  }
}

variable "cluster_name" {
  description = "Name of your existing Kubernetes cluster"
  type        = string
}

variable "cluster_region" {
  description = "Region of your Kubernetes cluster"
  type        = string
}

variable "cluster_version" {
  description = "Kubernetes version"
  type        = string
}

variable "node_pool_name" {
  description = "Name of the default node pool"
  type        = string
  default     = "node-pool"
}

variable "node_size" {
  description = "Size of nodes in the default pool"
  type        = string
  default     = "s-2vcpu-4gb"
}

variable "node_count" {
  description = "Number of nodes in the default pool"
  type        = number
  default     = 3
}

# Output the cluster details
output "cluster_endpoint" {
  value = digitalocean_kubernetes_cluster.existing.endpoint
}

output "cluster_id" {
  value = digitalocean_kubernetes_cluster.existing.id
}