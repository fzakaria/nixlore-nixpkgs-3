From: "comonoid" <comonoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?unknown_hash_algorithm_=E2=80=98sha512=E2=80=99_when_--upgrade_?= =?utf-8?q?to_16.03?=
Date: Tue, 10 May 2016 07:56:38 +0000
Message-ID: <15349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15349
X-GitHub-Login: comonoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Just
nix-channel --add "https://nixos.org/channels/nixos-16.03/" nixos
and trying to
nixos-rebuild dry-build --upgrade
It says
error: unknown hash algorithm ‘sha512’, at /nix/store/w4kmgqafriggn0xrb8xsgpm42y8nykrv-nixos-16.03.733.74139a6/nixos/pkgs/build-support/fetchurl/default.nix:101:3
### Steps to reproduce

Set up a new channel, then --upgrade
## Technical details

# nixos-version 
15.09.1245.6edbeb8 (Dingo)
# nix-env --version
nix-env (Nix) 1.10

Should i return to 15.09 and install something?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15349
