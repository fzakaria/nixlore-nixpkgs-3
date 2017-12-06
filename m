From: "MrSorcus" <MrSorcus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to build minimal ISO without X11?
Date: Wed, 06 Dec 2017 12:13:34 +0000
Message-ID: <32383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32383
X-GitHub-Login: MrSorcus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I don't understand why libX11 used in installation-cd-minimal.nix?
And how to disable X11 or any other unwanted packages?
Thanks for answer.

### Steps to reproduce
https://gist.github.com/MrSorcus/0eeedcf404be472ae0e1d0a2b9c42429 - nix derivation.
nix-build -A config.system.build.isoImage -I nixos-config=./nixos_cd_iso.nix ./default.nix


## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.65, NixOS, 18.03pre121732.cc1d7a358f5 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-18.03pre121732.cc1d7a358f5"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32383
