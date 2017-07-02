From: "praduca" <praduca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pgadmin3 not end up on system menu after install
Date: Sun, 02 Jul 2017 21:28:14 +0000
Message-ID: <27067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27067
X-GitHub-Login: praduca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
After installing pgadmin3, it fails to put an icon on the system launcher menu.

### Steps to reproduce

Install (nix-env -i pgadmin3)
log out OR reboot
try to locate the app on launcher menu

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: (run `nix-env --version`)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)
17.03.1449.2e983f14f6 (Gorilla)
nix-env (Nix) 1.11.11
"17.03.1449.2e983f14f6"
build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27067
