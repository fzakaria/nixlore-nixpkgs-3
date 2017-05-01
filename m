From: "StillerHarpo" <StillerHarpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam dont work in zsh
Date: Mon, 01 May 2017 19:31:05 +0000
Message-ID: <25406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25406
X-GitHub-Login: StillerHarpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
can't execute steam in zsh, but in bash.

### Steps to reproduce
$ steam
zsh: no such file or directory: /usr/bin/steam

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: (run `nix-env --version`)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25406
