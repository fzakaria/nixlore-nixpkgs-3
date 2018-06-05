From: "va1entin" <va1entin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Connection editor does not open in Plasma
Date: Tue, 05 Jun 2018 19:35:24 +0000
Message-ID: <41494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41494
X-GitHub-Login: va1entin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
A click on "Configure network connections..." in the Plasma networking applet does not do anything.

I have installed `plasma-nm`, `networkmanagerapplet`, `networkmanager`, `networkmanager-openvpn`
set `hardware.networkmanager.enable = true`
and my user is in the extraGroup `networkmanager`

I also rebuilt, switched and rebooted multiple times. According to the NixOS manual it should pretty much just work without any additional packages on Plasma.

### Steps to reproduce
Install plasma, do the above and click on "Configure network connections..." in the Plasma networking applet


## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.47, NixOS, 18.03.132597.9df3c53f38b (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.2`
 - channels(root): `"nixos-18.03, nixos-unstable-18.09pre137305.d91caac6c3e, old-17.09"`
 - channels(val): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41494
