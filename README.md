<div align="center">

# 🔐 AgentMujoKeeperTools

### Keeper trezor za OpenCode agente — službeni Python CLI, bez tajni u repou

[![MIT License](https://img.shields.io/badge/license-MIT-green.svg)](LICENSE)
[![PyPI](https://img.shields.io/badge/PyPI-keepercommander-blue.svg)](https://pypi.org/project/keepercommander/)
[![Keeper docs](https://img.shields.io/badge/docs-keeper.io-orange.svg)](https://docs.keeper.io/en/keeperpam/commander-cli)
![No secrets](https://img.shields.io/badge/secrets-none_in_repo-red.svg)

</div>

---

## 🧰 Šta je unutra

Jedan skill: `agentmujo-keeper-tools` — čitanje/pretraga Keeper zapisa kao JSON za agente, TOTP, dodavanje/izmjena zapisa, batch mode za server-side tokove.

| Komanda | Čemu služi |
|---|---|
| `keeper search "x" --format=json` | pretraga za agente (stabilan parse) |
| `keeper get <uid>` / `keeper list` | čitanje zapisa |
| `keeper totp <uid>` | 2FA kod |
| `keeper record-add/update` | upis/rotacija (samo uz odobrenje) |
| `keeper shell` / `supershell` | interaktivno za čovjeka |

## 🚀 Brzi start

```bash
./install.sh                 # kopira skill u ~/.config/opencode/skills
pip install keepercommander  # CLI (izolirani venv preporučen)
keeper --server EU login     # jednom, interaktivno
keeper search "github" --format=json
```

Pravila: `--batch-mode --skip-scan` za server-side pozive, tajne nikad u git/log, `delete-all` nikad bez pismenog naloga. Detalji u `skills/agentmujo-keeper-tools/SKILL.md`.

## 📂 Struktura

```text
skills/agentmujo-keeper-tools/SKILL.md  # skill (jedini izvor istine)
install.sh / uninstall.sh               # idempotentna instalacija
LICENSE                                 # MIT
```

Upstream: [Keeper-Security/Commander](https://github.com/Keeper-Security/Commander) (njihov kod, njihova licenca) — ovo je samo agentski omotač.
