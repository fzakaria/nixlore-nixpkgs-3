From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bluejeans browser plugin no longer seems to work (stable)
Date: Tue, 10 Jan 2017 15:11:55 +0000
Message-ID: <21780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21780
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

after a system update i tried to use bluejeans from the browser,
however the site no longer seems to work with the plugin

### Steps to reproduce
* install firefox and bluejeans in the system
* try to use it
* rpm download starts instead of the session

## Technical details

`16.09.1445.e9a8853 (Flounder)`

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: (run `nix-env --version`)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21780
