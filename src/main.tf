resource "yandex_vpc_network" "develop" {
  name = var.vpc_name_a
}
resource "yandex_vpc_subnet" "develop" {
  name           = var.vpc_name_a
  zone           = var.a_zone
  network_id     = yandex_vpc_network.develop.id
  v4_cidr_blocks = var.default_cidr_a
}


data "yandex_compute_image" "ubuntu-2204-lts" {
  family = "ubuntu-2204-lts"
}
resource "yandex_compute_instance" "platform" {
  name        = local.vm_web_name
  hostname    = var.vm_web_hostname
  platform_id = var.vms_resources["web"].platform_id
  zone        = var.vms_resources["web"].zone
  resources {
    cores         = var.vms_resources["web"].cores
    memory        = var.vms_resources["web"].memory
    core_fraction = var.vms_resources["web"].core_fraction
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu-2204-lts.image_id
      type     = var.vms_resources["web"].hdd_type
      size     = var.vms_resources["web"].hdd_size
    }
  }
  scheduling_policy {
    preemptible = true
  }
  network_interface {
    subnet_id = yandex_vpc_subnet.develop.id
    nat       = true
  }

  metadata = merge(var.vm_metadata, {
    ssh-keys           = "ubuntu:${var.vms_ssh_root_key}"
  })

}

# Создание сети в другой зоне и создание второй ВМ

resource "yandex_vpc_network" "prod" {
  name = var.vpc_name_b
}
resource "yandex_vpc_subnet" "prod" {
  name           = var.vpc_name_b
  zone           = var.b_zone
  network_id     = yandex_vpc_network.prod.id
  v4_cidr_blocks = var.default_cidr_b
}


data "yandex_compute_image" "ubuntu-2204-lts-db" {
  family = "ubuntu-2204-lts"
}
resource "yandex_compute_instance" "platform-b" {
  name        = local.vm_db_name
  hostname    = var.vm_db_hostname
  platform_id = var.vms_resources["db"].platform_id
  zone        = var.vms_resources["db"].zone
  resources {
    cores         = var.vms_resources["db"].cores
    memory        = var.vms_resources["db"].memory
    core_fraction = var.vms_resources["db"].core_fraction
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu-2204-lts.image_id
      type     = var.vms_resources["db"].hdd_type
      size     = var.vms_resources["db"].hdd_size
    }
  }
  scheduling_policy {
    preemptible = true
  }
  network_interface {
    subnet_id = yandex_vpc_subnet.prod.id
    nat       = true
  }

  metadata = merge(var.vm_metadata, {
    ssh-keys           = "ubuntu:${var.vms_ssh_root_key}"
  })

}