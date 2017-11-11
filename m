From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?attribute_=E2=80=98RSymphony=E2=80=99_missing_on_darwin?=
Date: Sat, 11 Nov 2017 01:50:36 +0000
Message-ID: <31508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31508
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I get this error:
```
error: attribute ‘RSymphony’ missing, at /nix/store/zfiwrns4xm1anh2bv487k98psmh6gq7b-nixpkgs-18.03pre119383.eafd703a63/nixpkgs/pkgs/development/r-modules/default.nix:77:8
```
while trying to evaluate nixpkgs.rPackages (```nix-env -qa -A nixpkgs.rPackages```).

/cc @hamishmack @peti @domenkozar

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
macOS

* Nix version: (run `nix-env --version`)
nix-env (Nix) 1.11.15

* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
18.03pre119383.eafd703a63

* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)
no

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31508
