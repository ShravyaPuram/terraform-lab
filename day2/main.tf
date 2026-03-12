terraform {
  required_providers {
    local = {
      source = "hashicorp/local"
      version = "~> 2.0"
    }
  }
}

provider "local" {}

variable "filename" {
  description = "Name of the file"
}

variable "message" {
  description = "Content inside the file"
}

resource "local_file" "example" {
  filename = var.filename
  content  = var.message
}

output "file_name" {
  value = var.filename
}
