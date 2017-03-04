From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python setuptools broken, taking out a number of python packages
Date: Sat, 04 Mar 2017 12:51:58 +0000
Message-ID: <23483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23483
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Fails to build for lack of `pyexpat`

### Steps to reproduce

[http://hydra.nixos.org/build/49592549/nixlog/1](Hydra log)

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: (run `nix-env --version`)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23483
