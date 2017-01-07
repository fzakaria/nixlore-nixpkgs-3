From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python: do not use pip to install wheels in buildPythonPackage
Date: Sat, 07 Jan 2017 16:03:44 +0000
Message-ID: <21736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21736
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

i created a fresh default.nix for a python repo i use, i forgot a few dependencies
the install process fetches them while happyly breaking building wheels

i expected to get a hard failure

i believe should not use pip to install packages

### Steps to reproduce

branch in the repo upcoming

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: (run `nix-env --version`) `nix-env (Nix) 1.11.5`

* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`) : `"17.03pre98383.7ee897a"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21736
