From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KGpg: gpg2 is not set as default. Results in Error
Date: Fri, 28 Apr 2017 11:52:55 +0000
Message-ID: <25286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25286
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I installed kgpg on my home desktop plasma 5 pc (nixos).

If I login then KGpg throw an error: "An error occured while scanning your keyring"
If I try to start it manualy in the console, either it throws that message or nothing happens.
If I try to start it manualy in the console with sudo, the error message appears, however also the KGpg Assistant Window appears.

EDIT:
It has nothing to do with starting as normal user or with sudo.
If I change the gnupg path in the kgpg settings from gpg to gpg2, the error message disappears and the key generation works.

## Technical details

* System: (NixOS: 17.03.1057.c545296adc (Gorilla))
* Nix version: (nix-env (Nix) 1.11.8)
* Nixpkgs version: ("17.03.1057.c545296adc")

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25286
