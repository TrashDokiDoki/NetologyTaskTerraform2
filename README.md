# NetologyTaskTerraform2

# Задание 1
В качестве ответа всегда полностью прикладывайте ваш terraform-код в git.
Убедитесь что ваша версия **Terraform** ~>1.12.0

1. Изучите проект. В файле variables.tf объявлены переменные для Yandex provider.
2. Создайте сервисный аккаунт и ключ. [service_account_key_file](https://terraform-provider.yandexcloud.net).
3. Сгенерируйте новый или используйте свой текущий ssh-ключ. Запишите его открытую(public) часть в переменную **vms_ssh_public_root_key**.
4. Инициализируйте проект, выполните код. Исправьте намеренно допущенные синтаксические ошибки. Ищите внимательно, посимвольно. Ответьте, в чём заключается их суть.
5. Подключитесь к консоли ВМ через ssh и выполните команду ``` curl ifconfig.me```.
Примечание: К OS ubuntu "out of a box, те из коробки" необходимо подключаться под пользователем ubuntu: ```"ssh ubuntu@vm_ip_address"```. Предварительно убедитесь, что ваш ключ добавлен в ssh-агент: ```eval $(ssh-agent) && ssh-add``` Вы познакомитесь с тем как при создании ВМ создать своего пользователя в блоке metadata в следующей лекции.;
6. Ответьте, как в процессе обучения могут пригодиться параметры ```preemptible = true``` и ```core_fraction=5``` в параметрах ВМ.

# Решение

1. Изучил файл variables.tf
2. Создал сервисный аккаунт и ключ

<img width="1842" height="296" alt="image" src="https://github.com/user-attachments/assets/00f55ac4-f38b-455a-b81e-cd2070083360" />

<img width="721" height="60" alt="image" src="https://github.com/user-attachments/assets/202a4ca6-a9dd-410c-8b3d-405491c4dd99" />

3. Далее я добавил существующий публичный ssh-ключ в переменные в terraforms

<img width="1288" height="982" alt="image" src="https://github.com/user-attachments/assets/f464532a-00da-47c3-aa42-63b13082cc10" />

4. После инициализации кода у меня не высветились синтаксические ошибки

<img width="1917" height="1079" alt="image" src="https://github.com/user-attachments/assets/4594cbfb-76a1-45c8-8dc0-7b44410473ee" />

В итоге я сидел и каждый раз прогонял `terraform plan` и `terraform apply` и исправлял недочёты.
В конечном счёте у меня получился такой `main.tf`

<img width="1916" height="1076" alt="image" src="https://github.com/user-attachments/assets/fdabffa6-a5b8-4b9c-a363-d8944fd20747" />

Из того что я переделал:
  * Я поменял образ ВМ
  * В блоке ресурсов для ВМ поменял количество ядер
  * В блоке `boot_disk` в строке `image_id` так же поменял версию убунты

<img width="1852" height="1009" alt="image" src="https://github.com/user-attachments/assets/e1e4c404-4d4c-46c2-bf54-a8be340dcaac" />

5. Далее я подключился к ВМ и выполнил команду из задания

<img width="1675" height="1042" alt="image" src="https://github.com/user-attachments/assets/e8598a3f-3031-429b-a29e-5d996c7582e6" />

6. Параметр `preemptible = true` позволяет сделать ВМ прерываемой. Благодаря этому она дешевле.
   Параметр `core_fraction=5` позволяет ВМ получать гарантированную долю vCPU, что делает её дешевле. Подходит для тестовых стендов в обучении.
   P.S. Сейчас минимальный параметр `core_fraction=20`

# Задание 2

1. Замените все хардкод-**значения** для ресурсов **yandex_compute_image** и **yandex_compute_instance** на **отдельные** переменные. К названиям переменных ВМ добавьте в начало префикс **vm_web_** .  Пример: **vm_web_name**.
2. Объявите нужные переменные в файле variables.tf, обязательно указывайте тип переменной. Заполните их **default** прежними значениями из main.tf. 
3. Проверьте terraform plan. Изменений быть не должно.

# Решение

1. Заменил все хард-код значения в файле `main.tf`

<img width="715" height="969" alt="image" src="https://github.com/user-attachments/assets/c5777edf-f02f-471b-9130-c62ed85bd9a2" />

2. В файле `variables.tf` добавил переменные для нового `main.tf`

<img width="1919" height="1078" alt="image" src="https://github.com/user-attachments/assets/5573739d-071a-4c98-aed2-c4fd53b4a461" />

3. Выполнил `terraform plan` и увидел, что изменений нет

<img width="1919" height="1078" alt="image" src="https://github.com/user-attachments/assets/0e01bf3c-9ec8-46b9-b175-80405b57b13e" />

# Задание 3

1. Создал новый файл и перенёс в него все переменные

<img width="1919" height="1079" alt="image" src="https://github.com/user-attachments/assets/acd989e3-08c0-4abd-a509-f70bb3e2078b" />

2. Добавил блок про вторую ВМ в `main.tf`, так же переименовал несколько текущих переменных и создал новые.

   Итоговые файлы:
   
<img width="1917" height="1079" alt="image" src="https://github.com/user-attachments/assets/39d0fa49-dd71-4a40-827e-cb3b5b6be15a" />

<img width="1919" height="1079" alt="image" src="https://github.com/user-attachments/assets/268719b7-e1f2-4832-9e9a-58fdb1d4c26d" />

3. Применил изменения.

<img width="1919" height="1079" alt="image" src="https://github.com/user-attachments/assets/9bed4c1d-37e7-4900-a4fc-416cf97a044a" />

Результат с Yandex Cloud.

<img width="1918" height="1079" alt="image" src="https://github.com/user-attachments/assets/c20c31df-5c52-425d-973a-6b0193348613" />

# Задание 4

1. Объявите в файле outputs.tf **один** output , содержащий: instance_name, external_ip, fqdn для каждой из ВМ в удобном лично для вас формате.(без хардкода!!!)
2. Примените изменения.

В качестве решения приложите вывод значений ip-адресов команды ```terraform output```.

# Решение

1. Создал `outputs.tf`

<img width="946" height="358" alt="image" src="https://github.com/user-attachments/assets/03fcfa6d-98e0-4205-a28a-7da3930b2eed" />

2. Применил изменения и вывод

<img width="1916" height="1079" alt="image" src="https://github.com/user-attachments/assets/a9d8833d-4dc3-46b3-b0fb-2b4af1f86860" />

# Задание 5

1. В файле locals.tf опишите в **одном** local-блоке имя каждой ВМ, используйте интерполяцию ${..} с НЕСКОЛЬКИМИ переменными по примеру из лекции.
2. Замените переменные внутри ресурса ВМ на созданные вами local-переменные.
3. Примените изменения.

# Решение

1. Заполнил файл locals.tf

<img width="575" height="145" alt="image" src="https://github.com/user-attachments/assets/5b351fbb-7adf-411d-8437-099085abc28a" />

2. Заменил в `main.tf` переменные у имён ВМ и применил изменения

<img width="1910" height="1078" alt="image" src="https://github.com/user-attachments/assets/9e26155a-b0c2-49fd-adba-a327f7ca7e09" />

# Задание 6

1. Вместо использования трёх переменных  ".._cores",".._memory",".._core_fraction" в блоке  resources {...}, объедините их в единую map-переменную **vms_resources** и  внутри неё конфиги обеих ВМ в виде вложенного map(object).  
   ```
   пример из terraform.tfvars:
   vms_resources = {
     web={
       cores=2
       memory=2
       core_fraction=5
       hdd_size=10
       hdd_type="network-hdd"
       ...
     },
     db= {
       cores=2
       memory=4
       core_fraction=20
       hdd_size=10
       hdd_type="network-ssd"
       ...
     }
   }
   ```
3. Создайте и используйте отдельную map(object) переменную для блока metadata, она должна быть общая для всех ваших ВМ.
   ```
   пример из terraform.tfvars:
   metadata = {
     serial-port-enable = 1
     ssh-keys           = "ubuntu:ssh-ed25519 AAAAC..."
   }
   ```  
  
5. Найдите и закоментируйте все, более не используемые переменные проекта.
6. Проверьте terraform plan. Изменений быть не должно.

# Решение

1. Создал map-переменную vms_resources

<img width="534" height="630" alt="image" src="https://github.com/user-attachments/assets/3fde3097-1e0a-4f25-b0b0-da67f26627f8" />

2. Создал отдельную map(object) переменную для блока metadata, но для ssh-keys мы не можем задать значение по умолчанию, так как оно зависит от var.vms_ssh_root_key

<img width="673" height="165" alt="image" src="https://github.com/user-attachments/assets/bed00706-2e5c-4601-8570-c070ee9b1483" />

3. Нашёл и закоментировал неиспользуемые переменные

<img width="1454" height="781" alt="image" src="https://github.com/user-attachments/assets/59855cc7-14ca-4fce-97fc-8588b93d76e3" />

4. Проверил всё `terraform plan` - изменений нет

<img width="1916" height="1079" alt="image" src="https://github.com/user-attachments/assets/68b0b3a0-b25a-4412-b0e9-5d02502f5e7a" />

# Приложение

Код из `main.tf`

```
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
```
