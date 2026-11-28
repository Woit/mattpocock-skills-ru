# Скиллы Мэтта Покока — по-русски

[![Книга](https://github.com/Woit/mattpocock-skills-ru/actions/workflows/book.yml/badge.svg)](https://github.com/Woit/mattpocock-skills-ru/actions/workflows/book.yml)

Я перевел документацию к [mattpocock/skills](https://github.com/mattpocock/skills) и сверстал из нее книгу: что делает каждый скилл, когда за него браться, как понять, что он работает.

29 глав · 244 с. A5 · 415 терминов · оригинал v1.3.2

**Скачать:** [book.pdf](https://github.com/Woit/mattpocock-skills-ru/releases/latest/download/book.pdf) — A5 · [book-a4.pdf](https://github.com/Woit/mattpocock-skills-ru/releases/latest/download/book-a4.pdf) — A4

<picture>
  <source media="(prefers-color-scheme: dark)" srcset=".github/images/main-flow-dark.svg">
  <img alt="Основной поток: /grill-with-docs оттачивает идею расспросом; если не все решается в разговоре — крюк через /handoff, /prototype и /handoff обратно. Сборка на несколько сессий: /to-spec, /to-tickets, затем /implement по тикету или /implement-spec за один запуск; иначе /implement в том же окне. В любом случае /tdd, /code-review, /pr, после сборки — /retro." src=".github/images/main-flow-light.svg">
</picture>

Основной поток из главы 02 `/ask-matt`: от идеи до поставки. У каждого скилла — номер его главы в книге.

## Что внутри

Переведены страницы `docs/` — объяснения для людей, те же тексты, что уроки на [aihero.dev/skills](https://www.aihero.dev/skills). Сами `SKILL.md`, которые читает агент, остаются английскими, поэтому команды, пути и метки в книге совпадают с оригиналом байт в байт.

- **I. Начало** — `setup-matt-pocock-skills`, `ask-matt`
- **II. Основной поток** — `grill-with-docs`, `to-spec`, `to-tickets`, `implement`, `code-review`, `retro`
- **III. Шейпинг** — `wayfinder`, `prototype`, `research`
- **IV. Инженерия** — `improve-codebase-architecture`, `diagnosing-bugs`, `triage`, `wizard`, `implement-spec`
- **V. Продуктивность** — `grill-me`, `handoff`, `to-questionnaire`, `teach`, `wait-what`, `writing-for-agents`
- **VI. Справочные** — `pr`, `codebase-design`, `domain-modeling`, `grilling`, `tdd`
- **Приложения** — метки триажа, архивная глава `resolving-merge-conflicts`, глоссарий RU ↔ EN, указатель скиллов

## Как сделано

Главы переводили разные сессии агента, а читаться они должны как одна книга. Поэтому все, что должно быть одинаковым во всех главах, живет в файлах, а не в памяти агента: термины — в [`glossary.md`](glossary.md), правила перевода — в [`style.md`](style.md), процесс — в [`CLAUDE.md`](CLAUDE.md). Каждая глава переводится с чистого контекста по этим файлам. Если правило не записано, его нет.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset=".github/images/pipeline-dark.svg">
  <img alt="Конвейер: оригинал закреплен на коммите; 0 — глоссарий до перевода, утверждаю я; 1 — пилот, глава 05, утверждаю я; 2 — перевод, 28 субагентов, одна глава в чистом контексте, новые термины возвращаются в глоссарий; 3 — механическая проверка build/check; 4 — независимая сверка пяти глав; 5 — сборка PDF, читаю я. Новая версия оригинала: дифф, перевод только изменившихся блоков, шаги 3 и 5." src=".github/images/pipeline-light.svg">
</picture>

Агент собирает факты и предлагает, решения за мной: глоссарий, пилот и готовую книгу я утверждал сам. Все остальное держат два механизма:

- **Проверка, которой не нужно доверять.** [`build/check`](build/check) сравнивает каждую главу с оригиналом через AST pandoc: число и типы блоков, код в блоках и в строке байт в байт, запрещенные варианты из глоссария, непереведенные термины, ссылки между главами, версию оригинала.
- **Сверка без контекста.** Пять самых плотных глав сверил [`translation-reviewer`](.claude/agents/translation-reviewer.md) — субагент, который не видел перевод в работе. Он нашел 37 замечаний ([`review/`](review/)), все внесены. Системная ошибка чинится во всех главах и становится правилом в `style.md`.

Сам процесс я спланировал скиллом `grilling` из этого же набора, и он опирается на приемы, которым учит книга:

| Шаг | Тот же прием в книге | Файл |
| --- | --- | --- |
| Термины решены до перевода, спорные вынесены мне | единый язык проекта (гл. 25 `domain-modeling`); факты — агенту, решения — человеку (гл. 26 `grilling`) | `glossary.md` |
| Правила для агентов — короткими файлами | гл. 22 `writing-for-agents` | `CLAUDE.md`, `style.md`, `.claude/agents/` |
| Глава — единица работы на одну чистую сессию | тикет (гл. 05 `to-tickets`, гл. 06 `implement`) | `manifest.tsv` |
| Субагенты пачками по 3–4 параллельно | гл. 16 `implement-spec` | [`chapter-translator`](.claude/agents/chapter-translator.md) |
| Механическая ошибка становится проверкой, а не строкой в инструкции | гл. 08 `retro` | `build/check` |
| Сверка по двум осям: смысл оригинала и правила перевода | гл. 07 `code-review` | `translation-reviewer`, `review/` |

## Что не получилось

- Субагенты обходят обычные слова, если те стоят в списке запретов у какого-нибудь термина: «задача», «обзор», «усилие» запрещены как перевод конкретных терминов, а переводчики избегали их и в обычном значении. Правило дописано в `style.md`, но хвосты в готовых главах вычищены не все — например, survey в главе 12 стал «обследованием».
- `build/check` ловит запрещенный вариант только целым словом: падежные формы проходят.
- Около 185 терминов, найденных при переводе, я утвердил пакетом, не разбирая каждый.
- Книга вычитана несколько раз, однако неровности все еще есть. Нашли — открывайте [issue](https://github.com/Woit/mattpocock-skills-ru/issues) с цитатой.

## Собрать самому

Linux (x86_64 или arm64), Python 3 и сеть:

```sh
git clone --recurse-submodules https://github.com/Woit/mattpocock-skills-ru
cd mattpocock-skills-ru
build/setup   # pandoc и tectonic закрепленных версий — в build/tools/
build/check   # сверка глав с оригиналом
build/book    # out/book.pdf и out/book-a4.pdf
```

Не Linux — сделайте форк: ту же сборку на каждый push прогоняет GitHub Actions, PDF лежат в артефактах запуска.

## Новая версия оригинала

Версия закреплена в [`SOURCE`](SOURCE): v1.3.2, коммит `6f7f783`. Перевод идет блок в блок с оригиналом, поэтому новую версию я догоняю переводом только изменившихся блоков, затем проверка и сборка — порядок в разделе «Переиздание» [`CLAUDE.md`](CLAUDE.md).

## Лицензия

Оригинал © 2026 Matt Pocock, MIT. Перевод распространяется на тех же условиях — см. [`LICENSE`](LICENSE).
