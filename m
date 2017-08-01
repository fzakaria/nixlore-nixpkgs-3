From: "sauyon" <sauyon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Quodlibet plugins aren't installed and don't work
Date: Tue, 01 Aug 2017 07:31:55 +0000
Message-ID: <27830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27830
X-GitHub-Login: sauyon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Title

### Steps to reproduce

* Install quodlibet, open plugins menu.
* Try to install plugins from quodlibet repo.

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
17.09pre111447.a7c8f5e419 (Hummingbird)
* Nix version: (run `nix-env --version`)
1.11.13
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
17.09pre111447.a7c8f5e419
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)
yes

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27830
