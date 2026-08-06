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

