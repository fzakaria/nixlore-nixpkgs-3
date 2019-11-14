From: "waynee95" <waynee95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Qt plugin issue when using steam-run
Date: Thu, 14 Nov 2019 19:09:31 +0000
Message-ID: <73414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73414
X-GitHub-Login: waynee95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just recently switched to NixOS, so I am pretty new to this. After posting this issue on the [nixos-discourse](https://discourse.nixos.org/t/qt-plugin-issue-when-using-steam-run/4759), I was asked to post this issue here. 

**Describe the bug**
When I use steam-run to start a specific program I get the following issue:
```
This application failed to start because it could not find or load the Qt platform plugin "xcb".

Available platform plugins are: linuxfb, minimal, offscreen, xcb.

Reinstalling the application may fix this problem.
```
That program is not freely available. The program in question is [RPG Maker MV](https://store.steampowered.com/app/363890/RPG_Maker_MV/).

This is the only program that I could not get working on my NixOS setup. So any help would be appreciated. 

**To Reproduce**
Steps to reproduce the behavior:
1. Use `run-steam` to start the program.

**Expected behavior**
The program starts.

**Screenshots**
I can provide some, if needed. But I don't think they show anything not already told.

**Additional context**
I already tried starting it with normal steam, which does not work due to non-standard locations for libraries. When I run the program inside an FHS environment I get the same error.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.80, NixOS, 19.09.891.80b42e630b2 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73414
