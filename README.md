# Архитектура аппаратных средств

**Товстенко Оскар Александрович** · 9/2-РПО-25/1 · 2 курс

[Домашние задания](LESSONS/) · [Практика](PRACTICES/) · [Теория](THEORY/README.md)

## Практическая работа

[Настройки BIOS и UEFI в симуляторе Lenovo](PRACTICES/practice_1_12.11.2026/otchet.md) · [Снимки экранов](PRACTICES/practice_1_12.11.2026/img/)

## Домашние работы

| № | Тема | Содержание | Работы |
|---|---|---|---|
| 01 | [Таблицы истинности](LESSONS/lesson-01/README.md) | Python и проверка 8 наборов входов | [Открыть](LESSONS/lesson-01/homework.md) |
| 02 | [От схемы к формуле и обратно](LESSONS/lesson-02/README.md) | Две формулы и схема | [Открыть](LESSONS/lesson-02/homework.md) |
| 03 | [Устройство и рабочий цикл процессора](LESSONS/lesson-03/README.md) | Два конспекта и документ Word | [Часть 1](LESSONS/lesson-03/cpu-notes.md) · [Часть 2](LESSONS/lesson-03/cycle.md) |
| 04 | [Логика и представление данных](LESSONS/lesson-04/README.md) | Расчёты и полный сумматор | [Открыть](LESSONS/lesson-04/test.md) |
| 05 | [Иерархия памяти и управление памятью в ОС](LESSONS/lesson-05/README.md) | Кэш, адресация и подкачка | [Открыть](LESSONS/lesson-05/memory.md) |
| 06 | [Материнская плата и совместимость комплектующих](LESSONS/lesson-06/README.md) | Выбор набора, слоты и диагностика | [Открыть](LESSONS/lesson-06/homework.md) |
| 07 | [Видеокарта и обработка кадра](LESSONS/lesson-07/README.md) | Схема, RTX 3070 и расчёт скорости | [Открыть](LESSONS/lesson-07/homework.md) |
| 08 | [Блок питания и охлаждение](LESSONS/lesson-08/README.md) | Расчёт мощности и сравнение кулеров | [Открыть](LESSONS/lesson-08/homework.md) |
| 09 | [UEFI и диагностика загрузки](LESSONS/lesson-09/README.md) | 10 задач по симулятору Lenovo | [Открыть](LESSONS/lesson-09/report.md) |
| 10 | [Аппаратная виртуализация](LESSONS/lesson-10/README.md) | Проверка ПК и распределение ресурсов | [Открыть](LESSONS/lesson-10/homework.md) |
| 11 | [UART, SPI и I²C](LESSONS/lesson-11/README.md) | Тактирование и подключение периферии | [Открыть](LESSONS/lesson-11/homework.md) |
| 12 | [Логические операции в Python](LESSONS/lesson-12/README.md) | Код, таблицы и вывод программы | [Открыть](LESSONS/lesson-12/homework.md) |

## Запуск программ

Из корневой папки репозитория в PowerShell с Python 3 можно выполнить

```powershell
py LESSONS/lesson-01/truth_tables.py
py LESSONS/lesson-12/logic_operations.py
```

Первая программа печатает отдельную таблицу для каждого выражения. Последняя сводит результаты в одну таблицу и сравнивает логические и побитовые операции.
