provider "google" {
  project     = "organic-storm-476711-i1"
  credentials = file("E:/stdymtrls/stdygcpkey/compute-terraform.json")
  region      = "asia-south1"
}


    resource "google_compute_network" "vpc_network"{ 
  project                 = "organic-storm-476711-i1"
  name                    = "vpc-test-network"
  auto_create_subnetworks = false
  mtu                     = 1460
}
resource "google_compute_subnetwork" "subnet-1" {
  name          = "test-sush-subnet1"
  ip_cidr_range = "10.2.0.0/16"
  region        = "asia-south1"
  network       = google_compute_network.vpc_network.id
}

# data "google_client_config" "current"{}

# output "project"{
#   value= data.google_client_config.current.project
# }