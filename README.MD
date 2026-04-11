# Terraform K8s Minikube

This is a test to provision with terraform with minikube.

## Pre-requisites

- kubectl
- minikube
- terraform
- docker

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
