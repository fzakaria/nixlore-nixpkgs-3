From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: steam: .desktop file is not accurate on KDE
Date: Thu, 15 Mar 2018 18:15:01 +0000
Message-ID: <37133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37133
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
> Could not find the program '/nix/store/f1prnbk9i0jpl8kvwriqxpf636v9nmsh-steam/bin/steam'

If I run `steam` from the terminal it runs fine.

### Steps to reproduce
Install steam, use KDE as your desktop, try to open steam from start menu.

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.24, NixOS, 18.03pre130932.cc4677c36ee (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37133
