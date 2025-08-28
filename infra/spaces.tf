resource "digitalocean_spaces_bucket" "terraform_state" {
  name   = "galaxy-terraform-state"
  region = var.spaces_region
}

# Create access keys for the Space
resource "digitalocean_spaces_bucket_object" "state_folder" {
  region = digitalocean_spaces_bucket.terraform_state.region
  bucket = digitalocean_spaces_bucket.terraform_state.name
  key    = "galaxy/.gitkeep"
  source = "/dev/null"
}

variable "spaces_region" {
  description = "Region for the DigitalOcean Space"
  type        = string
  default     = "fra1"
}

output "spaces_bucket_name" {
  value = digitalocean_spaces_bucket.terraform_state.name
}

output "spaces_endpoint" {
  value = "${digitalocean_spaces_bucket.terraform_state.region}.digitaloceanspaces.com"
}