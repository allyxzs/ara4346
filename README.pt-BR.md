# ✂️ ARA 4346 · Organizador · Edição de vídeo

[![CI](https://github.com/allyxzs/ara4346/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara4346/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara4346/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara4346/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara4346/)

## Sobre
Agent local-first e trilíngue para **Edição de vídeo** no papel de **Organizador**. Organize convidados, confirmações, mesas e responsabilidades.

- ✂️ Primeiro corte
- ✂️ Ritmo
- ✂️ Transições
- ✂️ Predefinições de exportação

## Print
![ARA 4346 screenshot](docs/screenshot.png)

## Demonstração
![ARA 4346 demo](docs/demo.gif)

## Como usar
Abra a página ao vivo, escolha English, Português ou Español (a escolha fica salva) e use as ferramentas da página. Suas entradas são salvas automaticamente neste navegador.

## Privacidade e limites
Tudo roda localmente: os dados ficam no seu navegador (localStorage), sem contas e sem rastreamento. Ferramenta educativa: não baixa nem redistribui obras protegidas.

## Desenvolvimento
Crystal is the primary language: the tested core lives in `src/ara4346.cr` with specs in `spec/ara4346_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
