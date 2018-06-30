From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: khal-0.9.9 fails to build
Date: Sat, 30 Jun 2018 06:52:38 +0000
Message-ID: <42805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42805
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
Processing ./khal-0.9.9-py3-none-any.whl
Collecting python-dateutil<=2.6.1 (from khal==0.9.9)
  Could not find a version that satisfies the requirement python-dateutil<=2.6.1 (from khal==0.9.9) (from versions: )
No matching distribution found for python-dateutil<=2.6.1 (from khal==0.9.9)
```
### Steps to reproduce

Just install khal.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.51, NixOS, 18.09pre143771.a8c71037e04 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(philipp): `"nixpkgs-18.09pre140731.c29d2fde74d"`
 - channels(root): `"nixos-18.09pre144567.e686bd27719"`
 - nixpkgs: `/home/philipp/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42805
