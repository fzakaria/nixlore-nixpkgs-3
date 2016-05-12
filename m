From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NetworkManager - lost connection after upgrade
Date: Thu, 12 May 2016 14:10:52 +0000
Message-ID: <15412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15412
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After upgrading to latest NixOS I lost wifi connection. Network manager is not showing network card (usb dongle), the driver is ok and "ip addr" shows the card.

Problem is known:
- https://bbs.archlinux.org/viewtopic.php?id=210868
- https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=817115
### Steps to reproduce

Upgrade nixpkgs to 7465bcd67a2177c63adeec66398b1b581260b31e or later (but problem appeared lot earlier)
## Technical details

Example of broken system:
- System: (NixOS, 16.09 unstable)
- Nix version: nixos-16.09pre82105.7465bcd
- Nixpkgs version: 16.09pre82105.7465bcd

Example of working system:
- System: (NixOS, 16.03)
- Nix version: 16.03pre75064.faae09f (Emu)
- Nixpkgs version: 16.03pre75064.faae09f

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15412
