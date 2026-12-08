From: "maxim-palshin" <maxim-palshin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] nyaterm: init at 2.1.5
Date: Tue, 08 Dec 2026 03:55:04 +0000
Message-ID: <599059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599059
X-GitHub-Login: maxim-palshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208035504.yG7G0BT_9lzzEZo09NPWKXjKS1lAoYoKJAn2wCwYxCE@z>

This PR adds NyaTerm 2.1.5. NyaTerm is a desktop client for SSH, SFTP, RDP, VNC, and more.

*Machine-translated from Russian.*

[Upstream release](https://github.com/nyakang/nyaterm/releases/tag/v2.1.5)

## Things done

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), and [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md).
- [x] Follows the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy).
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
- Tested:
  - [x] `nix-build lib/tests/maintainers.nix`
  - [x] NyaTerm window on Xvfb
  - [x] `nyaterm-mcp --transport stdio` (MCP initialize)
  - [x] `desktop-file-validate` and installed icons

---
GitHub: https://github.com/NixOS/nixpkgs/pull/599059
base-commit: d16bac8cb52058cd5a263695977399a1f0554488
