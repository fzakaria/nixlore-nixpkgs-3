From: "plumps" <plumps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Global shortcuts triggering dbus commands are defunct in Plasma
Date: Sat, 31 Mar 2018 13:04:43 +0000
Message-ID: <38219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38219
X-GitHub-Login: plumps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue

Global shortcuts can trigger Plasma Api via dbus. Like it's done for taking a screenshot with Spectactle. Unfortunately this doesn't work for any dbus related Shortcuts. Mapping Plasma internal commands (e.g. switch between applications) works though.

![Screenshot](https://i.imgur.com/MmF7KTq.png)

### Steps to reproduce

Install spectacle and press the `<PrintSc>` button.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.29, NixOS, 18.09pre133621.56fb68dcef4 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos"`
 - channels(plumps): `"nixpkgs-18.09pre133875.182dd989461"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38219
