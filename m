From: "ankhers" <ankhers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot search beamPackages
Date: Wed, 31 May 2017 17:33:09 +0000
Message-ID: <26279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26279
X-GitHub-Login: ankhers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I am currently unable to search `beamPackages`
```
error: anonymous function at /nix/store/53fik4s4mflzc3dbhxyvcdsrqsdjf2rg-nixpkgs-17.09pre108299.ec9a23332f/nixpkgs/pkgs/development/beam-modules/hex-packages.nix:1550:9 called without required argument ‘redix_0_3_6’, at /nix/store/53fik4s4mflzc3dbhxyvcdsrqsdjf2rg-nixpkgs-17.09pre108299.ec9a23332f/nixpkgs/lib/customisation.nix:56:12
```
### Steps to reproduce
`$ nix-env -f "<nixpkgs>" -qaP -A beamPackages`

## Technical details

* System: OSX 10.11.6
* Nix version: nix-env (Nix) 1.11.9
* Nixpkgs version: "17.09pre108299.ec9a23332f"
* Sandboxing enabled: No such file

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26279
