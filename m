From: "dckc" <dckc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: missing icons in tortoisehg toolbar
Date: Sat, 27 Feb 2016 16:57:00 +0000
Message-ID: <13507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13507
X-GitHub-Login: dckc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info

To make sure that we are on the same page:
- Kernel: (run `uname -a`)
  Linux pav 3.13.0-79-generic #123-Ubuntu SMP Fri Feb 19 14:27:58 UTC 2016 x86_64 x86_64 x86_64 GNU/Linux
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
  No LSB modules are available.
  Distributor ID: Ubuntu
  Description:    Ubuntu 14.04.4 LTS
  Release:    14.04
  Codename:   trusty
- Nix version: (run `nix-env --version`)
  nix-env (Nix) 1.10
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
  "16.03pre76763.be0abb3"

and the app itself is:

/nix/store/gxy7aws40mycs4d1zawxfwbbs5a3430q-tortoisehg-3.6/bin/tortoisehg
## Describe your issue here

Goto Revision and many other icons are missing and fall back to text.
### Expected result

A toolbar full of icons
### Actual result

A toolbar with icons for reload, stop, and home, followed by text buttons for Goto Revision, Filter Toolbar, etc.

secreenshot:

![thg-missing-icons](https://cloud.githubusercontent.com/assets/150986/13374101/a98dc558-dd40-11e5-8e48-c285f0aa385f.png)
### Steps to reproduce
1. `nix-env -i tortoisehg`
2. `tortoisehg`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13507
