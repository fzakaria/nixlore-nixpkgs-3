From: "diegueins680" <diegueins680@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SooperLooper install error
Date: Thu, 21 Jul 2016 00:51:43 +0000
Message-ID: <17135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17135
X-GitHub-Login: diegueins680
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When adding the sooperlooper package to configuration.nix, and trying to rebuild the system, I get errors. This is a link to the whole output: http://pastebin.com/QEupPdFv
### Steps to reproduce
1. Add sooperlooper to environment.systemPackages in configuration.nix
2. Run sudo nixos-rebuild test
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
  16.09pre85931.125ffff (Flounder)
- Nix version: (run `nix-env --version`)
  nix-env (Nix) 1.11.2
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
  "16.09pre85931.125ffff"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17135
