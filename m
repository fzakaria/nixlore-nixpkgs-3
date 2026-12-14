From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyrefly: 1.4.1 -> 1.5.2
Date: Mon, 14 Dec 2026 07:22:56 +0000
Message-ID: <595980.c7690891052@nixpkgs.nixlore.dev>
In-Reply-To: <595980@nixpkgs.nixlore.dev>
References: <595980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595980#issuecomment-7690891052
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 595980`
Commit: [`d7deac457b4a4bc59545077dc7d6314fe40401de`](https://github.com/NixOS/nixpkgs/commit/d7deac457b4a4bc59545077dc7d6314fe40401de) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d7deac457b4a4bc59545077dc7d6314fe40401de..pull/595980/head))
Merge: [`2053ef16aff3e89f597e4dcc182215f603035643`](https://github.com/NixOS/nixpkgs/commit/2053ef16aff3e89f597e4dcc182215f603035643)

Triggered by @evanwporter (115374841)
Logs: https://github.com/evanwporter/nixpkgs-review-gha/actions/runs/49223979526/attempts/1

---
### `x86_64-linux`
:white_check_mark: 7 packages built:

- pyrefly
- python313Packages.shacl2code
- python314Packages.shacl2code
- python313Packages.spdx-python-model
- vscode-extensions.meta.pyrefly
- python314Packages.spdx-python-model
- sbom-cve-check

---
### `aarch64-linux`
:x: 7 packages failed to build:

- pyrefly
- python314Packages.shacl2code
- python314Packages.spdx-python-model
- sbom-cve-check
- vscode-extensions.meta.pyrefly
- python313Packages.shacl2code
- python313Packages.spdx-python-model

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 7 packages built:

- pyrefly
- python313Packages.shacl2code
- python313Packages.spdx-python-model
- python314Packages.shacl2code
- python314Packages.spdx-python-model
- sbom-cve-check
- vscode-extensions.meta.pyrefly
