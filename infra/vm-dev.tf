data "yandex_compute_image" "dev_image" {
  family = var.image_family
}

resource "yandex_compute_instance" "vm_dev" {
  name     = var.vm_dev_name
  hostname = var.vm_dev_name
  zone     = var.zone
  platform_id = var.platform_id

  resources {
    cores  = var.cores
    memory = var.memory
    core_fraction = var.core_fraction
  }

  boot_disk {
    initialize_params {
      type     = var.disk_type
      image_id = data.yandex_compute_image.dev_image.id
      size     = var.disk_size
    }
  }

  network_interface {
    subnet_id            = yandex_vpc_subnet.infra_subnet[0].id
    nat                  = var.nat
    security_group_ids   = [yandex_vpc_security_group.infra_sg.id]
  }

  metadata = {
    serial-port-enable = "1"
    user-data = templatefile("${path.module}/init/vm-install.yml",
      {
        SSH_PUBLIC_KEY = var.ssh_public_key
      })
  }

  labels = {
    env = "dev"
  }
}

output "vm_dev_name" {
  value = yandex_compute_instance.vm_dev.name
}

output "vm_dev_address" {
  value = yandex_compute_instance.vm_dev.network_interface.0.nat_ip_address
}
