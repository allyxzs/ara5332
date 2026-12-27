# 🕊️ ARA 5332 · Chronicler · Stress Management

[![CI](https://github.com/allyxzs/ara5332/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5332/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5332/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5332/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5332/)

## About
A local-first, trilingual mind agent for **Stress Management** in the **Chronicler** role. Run the day: timeline, welcome and plan B.

- 🕊️ Stress Management goals
- 🕊️ Stress Management kit
- 🕊️ Stress Management calendar
- 🕊️ Stress Management favorites

## Screenshot
![ARA 5332 screenshot](docs/screenshot.png)

## Demo
![ARA 5332 demo](docs/demo.gif)

## How to use
Open the live page, pick English, Português or Español (your choice is saved), and use the tools on the page. Your entries are saved automatically in this browser.

## Privacy & limits
Everything runs locally: data stays in your browser (localStorage), with no accounts and no tracking. Educational well-being content only: it does not diagnose and does not replace therapy or professional care. If you are in crisis, seek professional or emergency help.

## Development
Crystal is the primary language: the tested core lives in `src/ara5332.cr` with specs in `spec/ara5332_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
