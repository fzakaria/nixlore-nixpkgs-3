From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Memtest86+ 5.01 reboots when started
Date: Wed, 04 Feb 2015 16:33:56 +0000
Message-ID: <6145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6145
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This first occurred in #4678, but after testing it seems that this is an issue unrelated to the syslinux bootloading since it also occurs in grub with iso_minimal on commit 2d19af8.

I see 3 possible solutions:
1. Fixing memtest86+ 5.01 somehow
2. Reverting to memtest86+ 4.20
3. Switching the ISO to memtest86 instead of memtest86+

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6145
