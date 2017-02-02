From: "polynomial" <polynomial@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update Opera to Eliminate Transparency Errors
Date: Thu, 02 Feb 2017 23:18:43 +0000
Message-ID: <22390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22390
X-GitHub-Login: polynomial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The current version of Opera in the tree throws security warnings because it is out of date

### Steps to reproduce

Install opera, try to use a secure site that requires transparency, i.e. slack, amazon.

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
16.09.1616.59d1d6e
* Nix version: (run `nix-env --version`)
1.11.6
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
16.09.1616.59d1d6e

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22390
