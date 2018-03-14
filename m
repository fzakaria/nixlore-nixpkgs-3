From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: grub: terminal_output console
Date: Wed, 14 Mar 2018 19:26:15 +0000
Message-ID: <37013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37013
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I'm trying to set up serial console, and for that I need to change "terminal_output gfxterm" to "terminal_output console"  in grub conf. But it seems to be hardcoded in nixos/modules/system/boot/loader/grub/install-grub.pl  and if I replace it in Perl file, my change will be overwritten during update. Is there any good way to change that permanently on my server?

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.7, NixOS, 18.03pre130932.cc4677c36ee (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0pre5968_a6c0b773`
 - channels(lf): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37013
