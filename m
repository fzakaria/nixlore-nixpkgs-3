From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typescript_7: 7.0.2 -> 7.1.2
Date: Fri, 18 Dec 2026 10:16:43 +0000
Message-ID: <604035.c7837414773@nixpkgs.nixlore.dev>
In-Reply-To: <604035@nixpkgs.nixlore.dev>
References: <604035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604035#issuecomment-7837414773
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review does not finish rebuilding all packages on GHA Linux runners, so I only targeted some of them.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 604035 --package vscode-json-languageserver --package gnomeExtensions.pop-shell --package typescript_7 --package ironcalc`
Commit: `76e827414b8108730cff12dff2516134068d07b8`

---
### `x86_64-linux`

  ✅ 4 packages built:

- typescript_7
- vscode-json-languageserver
- ironcalc
- gnomeExtensions.pop-shell

---
### `aarch64-linux`

  ✅ 4 packages built:

- typescript_7
- vscode-json-languageserver
- gnomeExtensions.pop-shell
- ironcalc

---

[Built in this run](https://github.com/kachick/nixpkgs-reviewing-workspace/actions/runs/50266123242) (nixpkgs-review 4.0.0)

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 604035`
Commit: `76e827414b8108730cff12dff2516134068d07b8`

---
### `aarch64-darwin` (sandbox=true)

  ✅ 12 packages built:

- element-desktop
- haskellPackages.aeson-typescript
- haskellPackages.servant-typescript
- ironcalc
- mcp-server-filesystem
- mcp-server-memory
- mcp-server-sequential-thinking
- spectral-language-server
- typescript (typescript_7)
- vscode-css-languageserver
- vscode-json-languageserver
- weylus

---

[Built in this run](https://github.com/kachick/nixpkgs-reviewing-workspace/actions/runs/50265867663) (nixpkgs-review 4.0.0)
