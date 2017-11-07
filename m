From: "MrSorcus" <MrSorcus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Why dependent packages doesn't recompiling?
Date: Tue, 07 Nov 2017 11:11:50 +0000
Message-ID: <31353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31353
X-GitHub-Login: MrSorcus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
https://gist.github.com/MrSorcus/a822a846e7c3916dcfeed80aff9dd5eb
Why kitty package doesn't recompile? How to rebuild all dependent packages?
I can't find any info about this.

### Steps to reproduce
Edit any dependency of any package, and run `nixos-rebuild switch`.

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
Laptop: 18.03pre119245.5cfd049a03 (Impala)
* Nix version: (run `nix-env --version`)
Laptop: nix-env (Nix) 1.11.15
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
Laptop: 18.03pre119245.5cfd049a03
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)
Laptop: build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31353
