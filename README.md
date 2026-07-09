# homebrew-zed

Личный Homebrew tap для форка [fred01/zed](https://github.com/fred01/zed).

Форк меняет ровно два поведения: изменённый на диске файл молча перечитывается
(даже с несохранёнными правками — диск главнее), а удалённый на диске файл
молча закрывает вкладку.

## Установка

```sh
brew install --cask fred01/zed/zed-personal
xattr -dr com.apple.quarantine "/Applications/Zed Dev.app"
```

Второй шаг обязателен: сборка подписана ad-hoc и не нотаризована, поэтому
Gatekeeper поставит на неё карантин, и `xattr` его снимает. (В старых версиях
Homebrew был флаг `brew install --cask --no-quarantine`, но в Homebrew 6.x его
убрали, так что снимаем карантин вручную.)

## Обновление

Cask использует `version :latest` — `brew upgrade` не увидит смену версии.
Чтобы поставить свежую сборку:

```sh
brew reinstall --cask fred01/zed/zed-personal
xattr -dr com.apple.quarantine "/Applications/Zed Dev.app"
```

Новые сборки создаются запуском workflow в форке:

```sh
gh workflow run personal_release.yml -R fred01/zed -f tag=personal-$(date +%F)
```
