variable "project_id" {
  description = "The GCP project ID"
  type        = string
  default     = "microservices-474909"
}

variable "region" {
  description = "The region for the cluster"
  type        = string
  default     = "us-central1"
}

variable "zone" {
  description = "The zone for the GKE cluster"
  default     = "us-central1-c"
}

variable "cluster_name" {
  description = "The name of the GKE cluster"
  type        = string
  default     = "demo-microservice-cluster"
}


