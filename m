From: "cybardev" <cybardev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyrefly: 1.4.1 -> 1.5.2
Date: Thu, 17 Dec 2026 14:02:14 +0000
Message-ID: <595980.c7808400002@nixpkgs.nixlore.dev>
In-Reply-To: <595980@nixpkgs.nixlore.dev>
References: <595980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595980#issuecomment-7808400002
X-GitHub-Login: cybardev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`56e4a53`](https://github.com/Defelo/nixpkgs-review-gha/commit/56e4a53b2fac37135ac02027bdadffc754d57ada))

Command: `nixpkgs-review pr 595980`
Commit: [`71b1dc692c23f703629f9ecd86c669886f1e68e4`](https://github.com/NixOS/nixpkgs/commit/71b1dc692c23f703629f9ecd86c669886f1e68e4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/71b1dc692c23f703629f9ecd86c669886f1e68e4..pull/595980/head))
Merge: [`5d7be1ed3214c0fb9f1dd9b0f545780e975f5c27`](https://github.com/NixOS/nixpkgs/commit/5d7be1ed3214c0fb9f1dd9b0f545780e975f5c27)

Logs: https://github.com/cybardev/nixpkgs-review-action/actions/runs/50055319718/attempts/2

---
### `x86_64-linux`

  :x: 7 packages failed to build:

- pyrefly
- python313Packages.shacl2code
- python313Packages.spdx-python-model
- python314Packages.shacl2code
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

  :x: 7 packages failed to build:

- pyrefly
- python313Packages.shacl2code
- python313Packages.spdx-python-model
- python314Packages.shacl2code
- python314Packages.spdx-python-model
- sbom-cve-check
- vscode-extensions.meta.pyrefly
