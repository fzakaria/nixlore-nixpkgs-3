From: "richsmith92" <richsmith92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: No man page for GHC
Date: Wed, 09 Nov 2016 18:13:27 +0000
Message-ID: <20281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20281
X-GitHub-Login: richsmith92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have ghc-8.0.1 installed with `nix-env -i`, but `man ghc` doesn't work. Seems like regression: https://github.com/NixOS/nixpkgs/issues/9265

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
16.09.733.246c937 (Flounder)
* Nix version: (run `nix-env --version`)
nix-env (Nix) 1.11.4
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
"16.09.733.246c937"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20281
