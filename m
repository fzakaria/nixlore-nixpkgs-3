From: "4goodapp" <4goodapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GRUB bootloader after installing NixOS.
Date: Fri, 27 Oct 2017 21:47:00 +0000
Message-ID: <30876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30876
X-GitHub-Login: 4goodapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
@srhb 
Specially for noob like me, It would be great to add in the manual How to boot into your other sytems, if you have any , after installing NixOS. Otherwise NixOS will overide the existing bootloader and you may have hard time to know how deal with that if you don't have enough experience with boot/GRUB stuff.

So I think something like this would be great:

*12. If you Already have any system running on your machine before installing NixOS, you may want to get back/boot on them after you finish installing/testing NixOS. So to do that, It's very easy, just add `boot.loader.grub.useOSProber = true;` in your configuration.nix file.*

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30876
