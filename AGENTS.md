# AGENTS.md — Vulcão app iOS

## Regra de ouro

**O app é construído e testado SÓ no CI.** Nada de build local no Xcode, nada de
`.xcodeproj` commitado, nada de IPA no repositório. O projeto é gerado pelo
XcodeGen a partir de `ios/project.yml`, e `.github/workflows/ci.yml` é a única
superfície de build.

## Por que

O IPA que as pessoas instalam é o que o CI gerou. Um arquivo montado à mão sai
com configuração, versão e SDK diferentes do publicado.

## Estrutura

- `ios/project.yml` — projeto gerado (alvo `Vulcan`, iOS 16)
- `ios/Vulcan/` — SwiftUI + WKWebView (o site dentro do app)
- `ios/Packages/VulcanCore/` — Swift Package com a política de URL e seus testes
- `.github/workflows/ci.yml` — testes, IPA sem assinatura, artefatos e publicação
- `.github/workflows/release.yml` — tag `v*` gera release neste repositório

## Convenções

- Swift 5.9, iOS 16 como piso, interface escura.
- O IPA sai **sem assinatura**: quem instala assina com o próprio Apple ID
  (Xcode ou AltStore). Não inventar perfil de assinatura no CI.
- Nada de segredo no repositório.
