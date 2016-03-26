From: "fkz" <fkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Printer driver for Canon MG5650 missing
Date: Sat, 26 Mar 2016 08:10:49 +0000
Message-ID: <14214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14214
X-GitHub-Login: fkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info

To make sure that we are on the same page:
- Kernel: Linux nixos 4.4.4 #1-NixOS SMP Thu Mar 3 23:10:04 UTC 2016 x86_64 GNU/Linux
- System: 16.09pre78286.0bf8a1a (Emu)
## Describe your issue here

added the printer Canon MG6600 series. The cups status page (http://localhost:631/printers) shows the following error:

Idle - "File "/nix/store/z2szc1awwxdv71hpxb1n5awsf25k3zjm-cups-progs/lib/cups/filter/cmdtocanonij2" not available: No such file or directory"

Indeed, cmdtocanonij2 doesn't exist in this directory.
### Steps to reproduce

I'm not completely sure anymore how I added the printer since it's already a while ago, I'm not sure if I downloaded a driver from the canon page. I'll try to add reproducable steps later.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14214
