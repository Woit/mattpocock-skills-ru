# mp-skills-ru

Русский перевод документации к скиллам Мэтта Покока — [mattpocock/skills](https://github.com/mattpocock/skills), папка `docs/` (те же тексты, что уроки на [aihero.dev/skills](https://www.aihero.dev/skills)). Переводятся объяснения — что делает скилл, когда его применять, предпосылки, частые вопросы, — а не сами `SKILL.md`.

Результат — одна книга в PDF (`out/book.pdf`), свёрстанная для чтения и печати.

Версия оригинала зафиксирована в [`SOURCE`](SOURCE). Перевод идёт блок в блок с оригиналом, поэтому новую версию можно догнать переводом только изменившихся абзацев.

## Начать

```sh
git submodule add https://github.com/mattpocock/skills upstream
git -C upstream checkout 6f7f7831a625f040a8e06a0e7954826b87ce775a
```

Дальше работа ведётся в Claude Code по [`CLAUDE.md`](CLAUDE.md).

## Лицензия

Оригинал © 2026 Matt Pocock, MIT. Перевод распространяется на тех же условиях — см. [`LICENSE`](LICENSE).
