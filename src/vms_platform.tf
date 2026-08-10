# vm_web

variable "vm_web_name" {
  type        = string
  description = "Имя ВМ web"
  default     = "netology-develop-platform-web"
}

variable "vm_web_hostname" {
  type        = string
  description = "Hostname ВМ web"
  default     = "netology-develop-platform-web"
}

/*
variable "vm_web_cores" {
  type        = number
  description = "Количество ядер ВМ web"
  default     = 2
}

variable "vm_web_memory" {
  type        = number
  description = "Объем RAM ВМ web (ГБ)"
  default     = 1
}

variable "vm_web_core_fraction" {
  type        = number
  description = "Доля vCPU для ВМ web"
  default     = 20
}

variable "vm_web_hdd_size" {
  type        = number
  description = "Размер диска ВМ web (ГБ)"
  default     = 10
}

variable "vm_web_hdd_type" {
  type        = string
  description = "Тип диска ВМ web"
  default     = "network-hdd"
}

variable "vm_web_platform_id" {
  type        = string
  description = "Платформа ВМ web"
  default     = "standard-v3"
}
*/
# vm_db

variable "vm_db_name" {
  type        = string
  description = "Имя ВМ db"
  default     = "netology-develop-platform-db"
}

variable "vm_db_hostname" {
  type        = string
  description = "Hostname ВМ db"
  default     = "netology-develop-platform-db"
}

/*
variable "vm_db_cores" {
  type        = number
  description = "Количество ядер ВМ db"
  default     = 2
}

variable "vm_db_memory" {
  type        = number
  description = "Объем RAM ВМ db (ГБ)"
  default     = 2
}

variable "vm_db_core_fraction" {
  type        = number
  description = "Доля vCPU для ВМ db"
  default     = 20
}

variable "vm_db_hdd_size" {
  type        = number
  description = "Размер диска ВМ db (ГБ)"
  default     = 10
}

variable "vm_db_hdd_type" {
  type        = string
  description = "Тип диска ВМ db"
  default     = "network-hdd"
}

variable "vm_db_platform_id" {
  type        = string
  description = "Платформа ВМ db"
  default     = "standard-v3"
}
*/

variable "vms_resources" {
  type = map(object({
    cores         = number
    memory        = number
    core_fraction = number
    hdd_size      = number
    hdd_type      = string
    platform_id   = string
    zone          = string
  }))
  description = "Параметры ресурсов для каждой ВМ"
  default = {
    web = {
      cores         = 2
      memory        = 1
      core_fraction = 20
      hdd_size      = 10
      hdd_type      = "network-hdd"
      platform_id   = "standard-v3"
      zone          = "ru-central1-a"
    }
    db = {
      cores         = 2
      memory        = 2
      core_fraction = 20
      hdd_size      = 10
      hdd_type      = "network-hdd"
      platform_id   = "standard-v3"
      zone          = "ru-central1-b"
    }
  }
}

variable "vm_metadata" {
  type = map(string)
  description = "Метаданные для всех ВМ (ssh-keys, serial-port-enable)"
  default = {
    serial-port-enable = "1"
    # значение ssh-keys будет подставлено через интерполяцию позже
  }
}