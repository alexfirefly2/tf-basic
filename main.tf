terraform {
  backend "remote" {
    hostname     = "ext-api-env2.dev.firefly.ai"
    organization = "66169d5af4992fc0bab04510"
    workspaces {
      name = "alextest"
    }
  }
}

provider "random" {
}

resource "random_pet" "server_name" {
  length    = 3
  separator = "-"
}

output "generated_server_name" {
  value       = random_pet.server_name.id
  description = "The resulting random name"
}
