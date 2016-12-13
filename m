From: "fstamour" <fstamour@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Typo in the name of a package (falcon)
Date: Tue, 13 Dec 2016 02:14:16 +0000
Message-ID: <21112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21112
X-GitHub-Login: fstamour
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Hi. Not a bug. Just a small typo.

I was searching for something in the [packages](https://nixos.org/nixos/packages.html), and I stubled onto a typo [here](https://github.com/NixOS/nixpkgs/blob/f52eaf4fb371112f7a5b28d71f97de71709002a0/pkgs/development/interpreters/falcon/default.nix#L4). The package is named `faclon` instead of `falcon`. The [top-level](https://github.com/NixOS/nixpkgs/blob/f52eaf4fb371112f7a5b28d71f97de71709002a0/pkgs/top-level/all-packages.nix#L4727) is ok tho.

### Steps to reproduce

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: (run `nix-env --version`)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21112
