variable "vpc_name" {
  description = "VPC Name"
  type = string
  default = "infra-network"
}

variable "net_cidr" {
  description = "Subnet structure"
  type = list(object({
    name = string,
    zone = string,
    prefix = string
  }))

  default = [
    { name = "infra-subnet-a", zone = "ru-central1-a", prefix = "10.129.1.0/24" }
  ]
}

variable "vm_dev_name" {
  type = string
  default = "vm-dev"
}

variable "vm_prod_name" {
  type = string
  default = "vm-prod"
}

variable "ssh_public_key" {
  description = "SSH Public Key"
  type = string
}

variable "cloud_id" {
  description = "Yandex Cloud ID"
  type        = string
}

variable "folder_id" {
  description = "Yandex Folder ID"
  type        = string
}

variable "network_name" {
  description = "VPC network name"
  type        = string
  default     = "infra-net"
}

variable "subnet_cidr" {
  description = "CIDR block for the subnet"
  type        = string
  default     = "10.0.0.0/24"
}

variable "prod_sg_name" {
  description = "Security group name for prod"
  type        = string
  default     = "prod-sg"
}

variable "nat" {
  type = bool
  default = true
}

variable "platform_id" {
  type = string
  default = "standard-v1"
}

variable "zone" {
  type = string
  default = "ru-central1-a"
}

variable "disk_type" {
  type = string
  default = "network-hdd"
}

variable "disk_size" {
  type = number
  default = 20
}

variable "cores" {
  type = string
  default = "2"
}

variable "memory" {
  type = string
  default = "2"
}

variable "core_fraction" {
  type = string
  default = "5"
}

variable "image_family" {
  type = string
  default = "ubuntu-2404-lts-oslogin"
}
