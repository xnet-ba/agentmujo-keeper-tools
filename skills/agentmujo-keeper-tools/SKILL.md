---
name: agentmujo-keeper-tools
description: Keeper vault via official Python CLI (keepercommander) — search/get records as JSON for agents, TOTP, record add/update, batch mode. Use when the user asks to read, search, add, or rotate a secret in Keeper, or wire a Keeper secret into an agent flow.
---

# AgentMujoKeeperTools

Keeper trezor kroz službeni `keepercommander` CLI (PyPI, MIT, testirano 18.1.12).
Nikakvi ključevi u repou, logovima ni agent-outputu — tajne samo iz trezora u memoriju/env.

## Install

```bash
pip install keepercommander            # izolirani venv preporučen
keeper --version                       # Keeper Commander, version 18.1.12
```

## Auth

```bash
keeper --server EU login               # regije: US EU AU CA JP GOV
keeper login -h                        # ostale opcije (config, keychain)
```

- Sesija može u OS keychain (default) ili `--config-file` (config.json).
- Server-side dohvat: `keeper --batch-mode --skip-scan <komanda>` (preskače BreachWatch scan pri loginu).
- Proxy po potrebi: `keeper --proxy http://host:port ...`.

## Recepti (sve bez interaktivnog shella)

```bash
keeper search "github" --format=json   # pretraga, JSON za agente
keeper list -l                         # sve, kratki prikaz
keeper get <uid-ili-naslov>            # detalji jednog zapisa
keeper totp <uid>                      # 2FA kod iz zapisa
keeper record-add --help               # dodavanje (prvo -h, pa polja)
keeper record-update --help            # izmjena postojećeg
keeper shell                           # interaktivno (čovjek)
keeper supershell                      # full-screen TUI (čovjek)
```

## Pravila za agente (obavezno)

1. Tajnu nikad ne upisivati u git, log, SKILL.md, README ni chat-transkript duže nego što mora — samo `search/get` u runtimeu, pa u env.
2. `--batch-mode --skip-scan` za sve server-side pozive (nema TTY, nema skeniranja).
3. `--format=json` kad output troši drugi alat/agent (stabilan parse).
4. `record-add/update/delete` i `delete-all` samo uz eksplicitno odobrenje čovjeka; `delete-all` nikad bez pismenog naloga.
5. Login sa `--user/--password` na CLI-u izbjegavati (vidi se u `ps`/historiji) — radije `keeper login` interaktivno ili config/keychain.

## Docs

- CLI vodič: https://docs.keeper.io/en/keeperpam/commander-cli
- Repo: https://github.com/Keeper-Security/Commander
