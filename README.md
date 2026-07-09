# homebrew-zed

Личный Homebrew tap для форка [fred01/zed](https://github.com/fred01/zed).

Форк меняет ровно два поведения: изменённый на диске файл молча перечитывается
(даже с несохранёнными правками — диск главнее), а удалённый на диске файл
молча закрывает вкладку.

## Установка

```sh
brew install --cask --no-quarantine fred01/zed/zed-personal
```

`--no-quarantine` обязателен: сборка подписана ad-hoc и не нотаризована, иначе
Gatekeeper её заблокирует.

## Обновление

Cask использует `version :latest` — `brew upgrade` не увидит смену версии.
Чтобы поставить свежую сборку:

```sh
brew reinstall --cask --no-quarantine fred01/zed/zed-personal
```

Новые сборки создаются запуском workflow в форке:

```sh
gh workflow run personal_release.yml -R fred01/zed -f tag=personal-$(date +%F)
```
