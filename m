From: "Qwertie1" <Qwertie1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Installing nixos on Macbook Air 7,1 fails. squashfs error unable to read id index table
Date: Tue, 30 May 2017 04:59:04 +0000
Message-ID: <26230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26230
X-GitHub-Login: Qwertie1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When I boot the Graphical live CD, 64-bit Intel/AMD it starts to boot and then gets stuck on
```
mounting /mnt-root/iso/nix-store.squashfs on /nix/.ro-store...
    squashfs: version 4.0 (2009/01/31) Phillip Lougher
    squashfs error: unable to read id index table
mount: mounting /dev/loop0 on /mnt-root/nix/.ro-store failed: Invalid argument
```
I am then given the option to start a shell or reboot

### Steps to reproduce

Happens every time I try to boot nixos on my Macbook 7,1

## Technical details

Using this iso to boot: https://d3g5gsiof5omrk.cloudfront.net/nixos/17.03/nixos-17.03.1203.58e227052d/nixos-graphical-17.03.1203.58e227052d-x86_64-linux.iso

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26230
