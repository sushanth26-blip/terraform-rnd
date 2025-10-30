provider "google" {
  project     = "organic-storm-476711-i1"
  region      = "asia-south1"
}

    resource "google_compute_network" "vpc_network"{ 
  project                 = "organic-storm-476711-i1"
  name                    = "vpc-test-network"
  auto_create_subnetworks = true
  mtu                     = 1460
}