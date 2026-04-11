# Terraform K8s Minikube

This is a test to provision with terraform, minikube and to deploy ArgoCD.

## Pre-requisites

- kubectl
- minikube
- terraform
- docker
- argocd

## Relevant commands

```bash
minikube start --driver=docker --memory=4096 --cpus=8
alias k='minikube kubectl --'
# Set the TF_VAR_host variable to the Kubernetes API server address
export TF_VAR_host=$(awk '/server/ {print $NF}' ~/.kube/config)
terraform init
terraform plan
terraform apply
k get pods -n namespace-app
```

## Deploy ArgoCD manually

```bash
k create namespace argocd
k apply -n argocd --server-side --force-conflicts -f https://raw.githubusercontent.com/argoproj/argo-cd/stable/manifests/install.yaml
# Wait till argocd pods are up
k port-forward -n argocd svc/argocd-server 8080:443
# By default argocd not exposed outside the cluster
k patch svc argocd-server -n argocd -p '{"spec": {"type": "LoadBalancer"}}'
# Decode secret from argocd-initial-admin-secret
```
