From: "OOPMan" <OOPMan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS Live USB/DVD fails in UEFI mode
Date: Thu, 02 Apr 2015 08:10:32 +0000
Message-ID: <7132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7132
X-GitHub-Login: OOPMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi guys

Recently I decided try NixOS. First I downloaded the 14.12 x86_64 graphical ISO and tested it in virtualbox. Everything worked nicely so I decided to give it a go on my base hardware.

Currently my system is dual-booting Windows 7 Ultimate x86_64 and Sabayon Linux x86_64 (A deriviative of Gentoo Linux). My intention is to replace Sabayon with NixOS.

However, when booting from either a DVD or USB stick in UEFI mode, the boot process stalls at a random point. The system still responds to CTRL+ALT+DEL but boot proceeds no further and no error significant messages are displayed. Booting from the DVD in BIOS mode works fine however :-/

I modified the kernel parameters on the USB stick to using loglevel 7 (maximum logging) and tried booting three times in UEFI mode. Each team, the boot stalled at a different stage and no common logging messages where displayed that could indicate why. I used a phone to screencap each time, you can see the results at https://plus.google.com/photos/116682673061080912644/albums/6132475820380017041

Just to be sure, I also tested the latest ChakraOS live ISO via UEFI USB and it works fine.

I'd love to be able to give you guys better information on what's going wrong if you can give me some idea as to what information would prove useful.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7132
