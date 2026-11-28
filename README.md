# Сетевые аномалии и методы их обнаружения

Авторы научного обзора — [VITYANA](https://github.com/VITYANA) и [j3nya](https://github.com/j3nya). В восьми разделах разбираются причины сетевых аномалий, способы измерения и разметки трафика, методы обнаружения и оценка детектора при возврате знакомой нагрузки.

**[Читать обзор в PDF](https://github.com/VITYANA/network-anomaly-review/blob/review/build/main.pdf)** · [План, авторы и литература](https://github.com/VITYANA/network-anomaly-review/blob/review/PLAN.md) · [Исходники параграфов](https://github.com/VITYANA/network-anomaly-review/tree/review/sections)

## Как устроена работа

В `review` хранится полный черновик. Для редактуры каждого параграфа создаём отдельную ветку от актуальной `review`. Один PR объединяет изменения этого параграфа и связанные с ними правки библиографии.

## Где искать текст и источники

| Файл в `review` | Назначение |
| --- | --- |
| [`PLAN.md`](https://github.com/VITYANA/network-anomaly-review/blob/review/PLAN.md) | Для каждого из 37 параграфов указаны ответственный автор, вопросы, ожидаемый результат, литература и ссылка на исходник. Для совместных параграфов описано распределение работы. |
| [`sections/`](https://github.com/VITYANA/network-anomaly-review/tree/review/sections) | По одному `.tex`-файлу на параграф. Первые два числа в имени — номера раздела и параграфа. Например, § 3.4 находится в `sections/03-04-artifacts.tex`. |
| [`main.tex`](https://github.com/VITYANA/network-anomaly-review/blob/review/main.tex) | Задаёт порядок разделов и подключает файлы через `\input`. |
| [`frontmatter/abstract.tex`](https://github.com/VITYANA/network-anomaly-review/blob/review/frontmatter/abstract.tex) | Название, общая подпись авторов, аннотация и ключевые слова. |
| [`refs.bib`](https://github.com/VITYANA/network-anomaly-review/blob/review/refs.bib) | Библиографические записи и ключи для `\cite{...}`. Формат списка литературы задан в `review.bst`. |
| [`preamble.tex`](https://github.com/VITYANA/network-anomaly-review/blob/review/preamble.tex), [`Makefile`](https://github.com/VITYANA/network-anomaly-review/blob/review/Makefile) | Настройки LaTeX и команда сборки PDF. |

## Как отредактировать параграф

**1. Скачать исходники обзора и создать ветку.** При первом запуске склонируйте репозиторий и перейдите в него.

```bash
git clone https://github.com/VITYANA/network-anomaly-review.git
cd network-anomaly-review
```

Дальше показан полный цикл для § 3.4 «Артефакты измерения и контроль качества телеметрии». В существующей копии начните с этого блока. Перед переключением веток проверьте свой рабочий каталог командой `git status`.

```bash
git switch review
git pull --ff-only origin review
git switch -c edit/03-04-artifacts
```

**2. Внести правку и проверить источник.** Откройте [план § 3.4](https://github.com/VITYANA/network-anomaly-review/blob/review/PLAN.md#34-артефакты-измерения-и-контроль-качества-телеметрии) и [файл параграфа](https://github.com/VITYANA/network-anomaly-review/blob/review/sections/03-04-artifacts.tex). Например, если добавляете случай потери пакетов при захвате, укажите, по какому независимому измерению её можно отличить от потери в сети. Утверждение из публикации сопровождайте ссылкой в тексте, например `~\cite{paxson2004}`. Для нового источника добавьте запись с уникальным ключом в `refs.bib` и используйте этот ключ в том же PR.

**3. Собрать и прочитать PDF.** Сборка выполняется из корня репозитория с помощью Make и [Tectonic](https://tectonic-typesetting.github.io/). Первая сборка может потребовать подключения к сети для загрузки ресурсов LaTeX.

```bash
make
```

Результат — `build/main.pdf`. Он также хранится в `review`, поэтому сразу после клонирования `make` может сообщить, что файл уже актуален. Для полной пересборки выполните `make -B`. Если ресурсы Tectonic уже в кэше, полностью пересобрать обзор без сети можно командой `make -B TECTONIC_FLAGS=--only-cached`. Откройте изменённый параграф в PDF, проверьте переносы в таблицах, номера ссылок и появление новых источников в списке литературы.

**4. Сделать коммит и отправить ветку.** Для примера с § 3.4 в коммит входят исходник и обновлённый PDF. Если редактировали `refs.bib`, добавьте его командой `git add refs.bib` до коммита.

```bash
git add -- sections/03-04-artifacts.tex build/main.pdf
git diff --cached --stat
git commit -m "FEAT: add a packet capture loss example to section 3.4"
git push -u origin edit/03-04-artifacts
```

**5. Открыть PR и обсудить изменения.** На GitHub выберите **base** `review` и **compare** `edit/03-04-artifacts`. В описании укажите номер параграфа, какой вывод изменился и на каком источнике он основан. Для того же действия через GitHub CLI:

```bash
gh pr create --base review --head edit/03-04-artifacts
```

Исправления по замечаниям добавляйте коммитами в эту же ветку. После `git push` они появятся в открытом PR. Если параллельные правки затронули `refs.bib` или `build/main.pdf`, сначала согласуйте текст и записи библиографии с актуальной `review`, затем соберите общий PDF из объединённых исходников. После слияния PR вернитесь на `review`, выполните `git pull --ff-only origin review` и создайте от неё ветку следующего параграфа.

## Как называть коммиты

Пишем сообщения по-английски в формате `TYPE: description`. Тип — в верхнем регистре, описание начинается с глагола и указывает предмет изменения.

| Тип | Когда использовать | Пример |
| --- | --- | --- |
| `FEAT` | Добавлен содержательный материал | `FEAT: add a packet capture loss example to section 3.4` |
| `FIX` | Исправлена фактическая ошибка, формула или ссылка | `FIX: correct the denominator for event recall` |
| `REFACTOR` | Изменена структура изложения с сохранением вывода | `REFACTOR: reorganize the discussion of queueing delay` |
| `DOCS` | Обновлена инструкция по работе с проектом | `DOCS: document the project workflow` |
