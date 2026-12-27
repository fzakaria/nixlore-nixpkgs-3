From: "joaomsa" <joaomsa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vopono: 1.0.1 -> 1.0.2
Date: Sun, 27 Dec 2026 11:45:58 +0000
Message-ID: <608015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608015
X-GitHub-Login: joaomsa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Upstream 1.0.2 changelog](https://github.com/jamesmcm/vopono/releases/tag/1.0.2)

New config tests check if iptables or nft in PATH

## Things done

- [x] Fits [CONTRIBUTING.md] and [pkgs/README.md].
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux: `nix build --no-link .#vopono`
- Tested:
  - [x] Cargo tests run by the package build (56 passed)
  - [x] `vopono --version` and `vopono sync airvpn --protocol wireguard --help`
  - [ ] Live AirVPN sync (requires an AirVPN API key)

Assisted-by: pi (GPT-6.2 Sol) — package update, local checks, and private drafting notes.

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy

---
GitHub: https://github.com/NixOS/nixpkgs/pull/608015
base-commit: d90fc276645ee06f152c8c8feaabf23bfce08201
