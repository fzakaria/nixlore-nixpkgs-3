From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nox-review is broke
Date: Fri, 24 Mar 2017 00:26:49 +0000
Message-ID: <24261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24261
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I believe https://github.com/NixOS/nixpkgs/pull/24133 caused nox-review to break as it gives undefind variable gtk in qt-5/5.7.nix

When looking at the changes I see gtk3 defind, but below i see gnome3.gtk(which would be the undefind one)

### Steps to reproduce

nox-review anything

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: (run `nix-env --version`)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24261
