variable "ssh_user" {
  description = "SSH user for Docker host"
  type        = string
  default     = "docker"  
}

variable "ssh_host" {
  description = "SSH host for Docker"
  type        = string
}

variable "ssh_port" {
  description = "SSH port for Docker"
  type        = number
  default     = 22
}
variable "mysql_db_name" {
  description = "Database name for MySQL"
  type        = string
  default     = "example_db"
}

variable "mysql_user" {
  description = "MySQL user name"
  type        = string
  default     = "example_user"
}