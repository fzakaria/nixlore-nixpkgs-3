From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Mount a separate filesystem for /run/setuid-wrapper-dirs
Date: Wed, 21 Sep 2016 09:56:11 +0000
Message-ID: <18689.c248565309@nixpkgs.nixlore.dev>
In-Reply-To: <18689@nixpkgs.nixlore.dev>
References: <18689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18689#issuecomment-248565309
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar on 16.09:
```
machine# finalising the installation...
machine# updating GRUB 2 menu...
machine# installing the GRUB 2 boot loader on /dev/vda...
machine# Installing for i386-pc platform.
machine# Installation finished. No error reported.
machine# setting up /etc...
machine# /nix/var/nix/profiles/system/activate: line 92: mountpoint: command not found
machine# mount: devtmpfs is already mounted or /dev busy
machine#        devtmpfs is already mounted on /dev
machine#        devtmpfs is already mounted on /tmp/root/dev
machine#        devtmpfs is already mounted on /tmp/root/mnt/dev
machine# /nix/var/nix/profiles/system/activate: line 92: mountpoint: command not found
machine# mount: devpts is already mounted or /dev/pts busy
machine#        devpts is already mounted on /dev/pts
machine#        devpts is already mounted on /tmp/root/dev/pts
machine#        devpts is already mounted on /tmp/root/mnt/dev/pts
machine# /nix/var/nix/profiles/system/activate: line 92: mountpoint: command not found
machine# /nix/var/nix/profiles/system/activate: line 92: mountpoint: command not found
machine# mount: proc is already mounted or /proc busy
machine#        proc is already mounted on /proc
machine#        proc is already mounted on /tmp/root/proc
machine#        proc is already mounted on /tmp/root/mnt/proc
machine# /nix/var/nix/profiles/system/activate: line 92: mountpoint: command not found
machine# /nix/var/nix/profiles/system/activate: line 92: mountpoint: command not found
machine# /nix/var/nix/profiles/system/activate: line 92: mountpoint: command not found
machine# mount: sysfs is already mounted or /sys busy
machine#        sysfs is already mounted on /sys
machine#        sysfs is already mounted on /tmp/root/sys
machine#        sysfs is already mounted on /tmp/root/mnt/sys
machine# Initializing machine ID from random generator.
machine: exit status 1
machine: output: 
error: command `nixos-install < /dev/null >&2' did not succeed (exit code 1)
command `nixos-install < /dev/null >&2' did not succeed (exit code 1)
```
EDIT: let me check if rebasing went wrong...
