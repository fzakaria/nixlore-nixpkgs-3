From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rustc darwin broken on hydra
Date: Mon, 16 Jan 2017 18:23:01 +0000
Message-ID: <21936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21936
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
rustc fails tests on hydra

### Steps to reproduce
The [Hydra build log](http://hydra.nixos.org/build/46497859/nixlog/2)

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: (run `nix-env --version`)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21936
