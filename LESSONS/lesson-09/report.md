# UEFI и диагностика загрузки

Пункты 1–3 — порядок проверки. Остальные разобрал по [практике на Lenovo ThinkPad](../../PRACTICES/practice_1_12.11.2026/otchet.md).

## 1. Виртуализация

В `Security → Virtualization` у Intel ищу Intel Virtualization Technology, у AMD — SVM. После перезагрузки проверяю [статус в Windows](../lesson-10/homework.md).

## 2. TPM и BitLocker

Состояние TPM можно узнать в `Security → Security Chip` или через `tpm.msc` в Windows. TPM защищает ключи BitLocker. Перед изменениями в UEFI нужно проверить доступ к ключу восстановления.

## 3. Что произойдёт после отключения питания

В `Config → Power` ищу пункт After Power Loss. Он есть не на всех моделях.

- Power On — компьютер включится, когда вернётся питание.
- Power Off — останется выключенным.
- Last State — вернётся в прежнее состояние.

Для удалённого ПК я бы выбрал Power On, чтобы после сбоя его не пришлось включать вручную.

## 4. Secure Boot

В `Security → Secure Boot` сменил On на Off и обратно. При включённом Secure Boot прошивка проверяет подпись загрузчика.

![Secure Boot выключен](../../PRACTICES/practice_1_12.11.2026/img/03-secure-off.png)

![Secure Boot включён](../../PRACTICES/practice_1_12.11.2026/img/03-secure-on.png)

## 5. Режим и порядок загрузки

В `Startup → Boot Mode` переключил Quick на Diagnostics и обратно. В режиме Diagnostics при запуске видна диагностическая заставка.

![Режим загрузки](../../PRACTICES/practice_1_12.11.2026/img/08-boot-mode.png)

В `Startup → Boot` поставил USB HDD первым, NVMe0 вторым. Если нужно загрузиться с флешки только один раз, проще нажать F12.

![USB перед NVMe](../../PRACTICES/practice_1_12.11.2026/img/02-boot-after.png)

## 6. Пароли

В `Security → Password` я задавал Supervisor Password. Он ограничивает изменение настроек UEFI. Для запроса пароля при включении нужен Power-On Password.

![Список паролей](../../PRACTICES/practice_1_12.11.2026/img/04-password-enabled.png)

## 7. Режим SATA

В Config у этой модели нет отдельной настройки SATA. Если переключить AHCI и RAID после установки Windows, система может не загрузиться без нужного драйвера.

![Доступные настройки Config](../../PRACTICES/practice_1_12.11.2026/img/07-config.png)

## 8. Журнал событий

BIOS Event Log находится внизу раздела Main. Для поиска причины сбоя нужны код и время ошибки. Журнал не очищал.

![Пункт журнала](../../PRACTICES/practice_1_12.11.2026/img/09-bios-event-log.png)

## 9. Сброс настроек

После `Restart → Load Factory Defaults` первым снова стал Windows Boot Manager. Перед сбросом на рабочем ПК стоит записать порядок загрузки и режим контроллера и убедиться, что доступен ключ восстановления.

![Подтверждение сброса](../../PRACTICES/practice_1_12.11.2026/img/05-factory-confirm.png)

## 10. Подготовка рабочего места

1. В Main сверить модель компьютера и версию UEFI.
2. Проверить TPM, Secure Boot и виртуализацию.
3. Настроить пароль и поведение после сбоя питания по требованиям организации.
4. Для установки ОС выбрать флешку. После установки проверить, что первым стоит Windows Boot Manager.
5. Сохранить настройки через F10 и повторно зайти в Setup для проверки.

![Сводка системы](../../PRACTICES/practice_1_12.11.2026/img/03-main.png)

![Сохранение настроек](../../PRACTICES/practice_1_12.11.2026/img/10-f10.png)

[К заданию](README.md)
