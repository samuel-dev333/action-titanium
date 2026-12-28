# Titanium Build Action v1.26.6.1

Action composta reutilizável para configurar, compilar e testar o compilador Titanium (C++17/LLVM).

## Requisitos

- Código-fonte da Titanium já disponível no workspace do workflow chamador.
- CMake, Ninja e compilador C++17 no `PATH`.
- Instalação de desenvolvimento LLVM completa, incluindo `LLVMConfig.cmake`.

## Versão

Versão da Action: `1.26.6.1`.

## Uso

```yaml
- name: Build and test Titanium
  id: titanium
  uses: samuel-dev333/action-titanium@76b1359195378b75444939f85e646d6c672cebaa
  with:
    llvm-dir: ${{ env.LLVM_DIR }}
    build-dir: build
    build-type: Release
    run-tests: "true"

- name: Show compiler path
  run: echo "${{ steps.titanium.outputs.compiler-path }}"
```

Em workflows de produção, prefira fixar `uses` em um SHA completo revisado, em vez da referência mutável `main`.

## Entradas

| Entrada | Obrigatória | Padrão | Descrição |
|---|---:|---|---|
| `llvm-dir` | Sim | — | Diretório que contém `LLVMConfig.cmake`. |
| `build-dir` | Não | `build` | Diretório de build do CMake. |
| `build-type` | Não | `Release` | Configuração de build do CMake. |
| `run-tests` | Não | `true` | Executa CTest quando definido como `true`. |

## Saída

| Saída | Descrição |
|---|---|
| `compiler-path` | Caminho absoluto do executável `titc` compilado. |

A Action não instala LLVM, não publica Releases e não envia pacotes. O workflow chamador deve fornecer a toolchain, executar validações específicas da plataforma e controlar a publicação.

## Android/Termux

A Action compila o executável host `titc`, executa o CTest e verifica que os quatro backends Android estão registrados. Os testes do compilador também validam a emissão de objetos ELF Android.

Para criar e executar um ELF no próprio Termux, use o script completo do repositório Titanium:

```sh
pkg install clang cmake ninja llvm binutils git
./scripts/build-android-termux.sh
```

A Action não emula um dispositivo Android nem afirma que um executável foi executado em todas as ABIs. A validação de linkedição Android com NDK ocorre no CI do repositório Linguagem-Titanium; a execução nativa no Termux deve ser confirmada no dispositivo correspondente.

## Validação

O workflow deste repositório verifica a estrutura da Action e os comandos essenciais em cada push e pull request direcionado à branch `main`.
