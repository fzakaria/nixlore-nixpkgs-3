From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Live CD on USB stick doesn't work on Mac
Date: Tue, 04 Nov 2014 11:10:53 +0000
Message-ID: <4828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4828
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 14.11 LiveCD, when written to a USB stick using the instructions at https://nixos.org/wiki/Installing_NixOS_from_a_USB_stick#Hybrid_image, doesn't boot. Holding Option at restart time doesn't show the USB disk as an option in the list.

Disk Utility says that the USB stick doesn't have a partition scheme, although the hybrid ISO is supposed to have one?

What does make it visible in the boot loader, is formatting a USB stick with GUID partition table and ExFAT, and copying the ISO contents onto it. I suppose that could be the permanent workaround?

Cc: @lethalman @bobvanderlinden @copumpkin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4828
