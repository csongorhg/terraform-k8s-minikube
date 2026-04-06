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
  host           = "https://127.0.0.1:63546"
  config_path    = "~/.kube/config"
  config_context = "minikube"
}
