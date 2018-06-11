From: "PlasmaShift" <PlasmaShift@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ledger-autosync is missing
Date: Mon, 11 Jun 2018 11:43:33 +0000
Message-ID: <41836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41836
X-GitHub-Login: PlasmaShift
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Can't find ledger-autosync or subsequently install it

I can see evedancs that ledger-autosync was installable in
[https://github.com/NixOS/nixpkgs/issues/13411](url)

### Steps to reproduce
nix search ledger-autosync
nix-env -iA nixos.python27Packages.ledger-autosync
nix-env -iA nixos.pythonPackages.ledger-autosync

don't find it


## Technical details

nix-shell -p nix-info --run "nix-info -m"                                                                                                       ~/
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.43, NixOS, 18.09pre140958.696c6bed4e8 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.2`
 - channels(root): `"nixos-18.09pre140958.696c6bed4e8, unstable-18.03pre119292.cfafd6f5a8, nixpkgs-18.03pre117898.5a21efdcdf"`
 - channels(PlasmaStrike): `"nixos-18.03pre126798.42b9b8f7c86"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


## As a side note
On NixOs unstable how do I install a specific channel version of Emacs, i want Emacs 26. I can see hydra is building Emacs successfully here [https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.emacs26.x86_64-linux](url) But don't know how to get one of those builds in my config?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41836
