From: "GallagherCommaJack" <GallagherCommaJack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zeromq4-haskell fails tests, fails to install on 18.09
Date: Fri, 12 Oct 2018 22:43:56 +0000
Message-ID: <48296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48296
X-GitHub-Login: GallagherCommaJack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Tried to install ihaskell, it reliably fails to build due to zeromq4-haskell failing tests.
I was able to install on a machine running 18.03, but on my 18.09 machine it fails.
Output from the attempt [here](https://gist.github.com/GallagherCommaJack/0df39a26dba7331086ecc70c81baa74a)

### Steps to reproduce
`nix-shell -p haskellPackages.zeromq4-haskell`

## Technical details

nix-info results:
- system: `"x86_64-linux"`
 - host os: `Linux 4.14.74, NixOS, 18.09.809.de37b4c18c0 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(jack): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48296
