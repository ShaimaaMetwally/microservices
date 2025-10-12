output "gke_cluster_name" {
  value = google_container_cluster.primary.name
}

output "gke_region" {
  value = google_container_cluster.primary.location
}

