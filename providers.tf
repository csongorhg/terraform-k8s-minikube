terraform {
  required_providers {
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "3.0.1"
    }
  }
}

provider "kubernetes" {
  # Find host variable via
  # awk '/server/ {print $NF}' ~/.kube/config
  host           = var.host
  config_path    = "~/.kube/config"
  config_context = "minikube"
}
