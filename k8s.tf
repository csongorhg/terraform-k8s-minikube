resource "kubernetes_namespace_v1" "ns-app" {
  metadata {
    name = "namespace-app"
  }
}

resource "kubernetes_deployment_v1" "ns-app" {
  metadata {
    name = "example-deployment"
    labels = {
      color = "blue"
    }
    namespace = "namespace-app"
  }

  spec {
    replicas = 2

    selector {
      match_labels = {
        color = "blue"
      }
    }

    template {
      metadata {
        labels = {
          color = "blue"
        }
      }

      spec {
        container {
          image = "nginx:1.29.7"
          name  = "nginx-app"

          resources {
            limits = {
              cpu    = "500m"
              memory = "512Mi"
            }
            requests = {
              cpu    = "250m"
              memory = "50Mi"
            }
          }
        }
      }
    }
  }
}
