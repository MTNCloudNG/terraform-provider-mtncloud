terraform {
  required_providers {
    mtncloud = {
      source  = "mtncloudng/mtncloud"
      version = "~> 0.13.0"
    }
  }
}

# Credentials come from the environment (see below), so none are written here.
provider "mtncloud" {
  url = "https://console.cloud.mtn.ng"
}
