# Vulcão — iOS

App iOS do Observatório do Vulcão: uma casca nativa em SwiftUI + WKWebView sobre
[vulcao.org](https://vulcao.org). Links do site ficam dentro do app; qualquer
outro site abre no Safari.

O app é construído **somente no CI** (GitHub Actions, runner macOS). Não há
build local: o projeto Xcode é gerado pelo XcodeGen a partir de `ios/project.yml`
e nunca é commitado.

- Testes de política de URL: `ios/VulcanCore` (Swift Package, `swift test`)
- IPA sem assinatura: publicado como arquivo real na release `apps` do repositório
  principal do Vulcão, junto com os builds das outras plataformas.
- Instalar no aparelho: Xcode (Window → Devices) ou AltStore; a assinatura fica a
  cargo de quem instala, com o Apple ID de cada um.

Repositórios irmãos: [vulcan-android](https://github.com/VulcanObservatory/vulcan-android) ·
[vulcan-windows](https://github.com/VulcanObservatory/vulcan-windows) ·
[vulcan-macos](https://github.com/VulcanObservatory/vulcan-macos)

Licença: GNU GPL v3 (o projeto do Vulcão é software livre; veja `LICENSE`).
