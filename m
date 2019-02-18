From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dwarf Fortress: DFHack not launching automatically, loading to black screen
Date: Mon, 18 Feb 2019 20:07:49 +0000
Message-ID: <56013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56013
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

In `dwarf-fortress-full`:

`dfhack` halts on a black screen after world load.

`dwarf-fortress` does not open a `dfhack` instance.

### Steps to reproduce

Install package `dwarf-fortress-packages.dwarf-fortress-full` from unstable Nix channel.

Run `dwarf-fortress`. Note that DFHack does not open automatically as indicated by the DFHack manual.

Run `dfhack`. Note that a `dwarf-fortress` instance launches. Menu looks good, world selection looks good. But after world load the screen goes black.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.17.19, NixOS, 18.03.133400.138f2cc707d (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.03, unstable, nixos-unstable-19.03pre166987.bc41317e243"`
 - channels(matt): `"unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56013
