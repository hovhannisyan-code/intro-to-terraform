terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0.1"
    }
  }
  required_version = ">=1.8.4" /*Многострочный комментарий.
 Требуемая версия terraform */
}
provider "docker" {
  host     = "ssh://${var.ssh_user}@${var.ssh_host}:${var.ssh_port}"
  ssh_opts = ["-o", "StrictHostKeyChecking=no", "-o", "UserKnownHostsFile=/dev/null"]
}

#однострочный комментарий

resource "random_password" "random_string" {
  length      = 16
  special     = false
  min_upper   = 1
  min_lower   = 1
  min_numeric = 1
}


resource "docker_image" "nginx" {
  name         = "nginx:latest"
  keep_locally = true
}

resource "docker_container" "nginx" {
  image = docker_image.nginx.image_id
  name  = "example_${random_password.random_string.result}"

  ports {
    internal = 80
    external = 9090
  }
}

resource "random_password" "mysql_user_password" {
  length           = 20
  special          = true
}

resource "docker_image" "mysql" {
  name         = "mysql:8"
  keep_locally = true
}

resource "docker_container" "mysql" {
  name  = "mysql"
  image = docker_image.mysql.image_id
  restart = "unless-stopped"


  ports {
    internal = 3306
    external = 3306
    ip       = "127.0.0.1"
  }


  env = [
    "MYSQL_ROOT_PASSWORD=root_${random_password.random_string.result}",
    "MYSQL_DATABASE=${var.mysql_db_name}",
    "MYSQL_USER=${var.mysql_user}",
    "MYSQL_PASSWORD=pass_${random_password.mysql_user_password.result}",
    "MYSQL_ROOT_HOST=%",
  ]


  mounts {
    target = "/var/lib/mysql"
    type   = "volume"
    source = "mysql_data"
  }
}