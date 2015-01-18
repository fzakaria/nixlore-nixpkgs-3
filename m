From: "purefn" <purefn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Blank screen after choosing NixOS on LiveCD
Date: Sun, 18 Jan 2015 20:07:35 +0000
Message-ID: <5829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5829
X-GitHub-Login: purefn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been trying to get NixOS 14.12 on my computer where I'm currently running Arch Linux.  It is an older Apple tower, with a GeForce 8800 GT video card.

I first tried the graphical live CD.  It boots, gets to grub, then says "error: no suitable video mode found. Booting in blind mode."

I gave up on the graphical live CD and tried the minimal CD instead.  Similarly, the grub menu displays and then tries to boot the kernel.  But this time I just get a blank screen.

I was booting from a USB key and tried creating it with both unetbootin and doing the "alternative" grub install described on the USB install page.  I also tried blacklisting the nouveau with `modprobe.blacklist=nouveau`.  I tried other variations like `nouvea.blacklist=1` and `nomodeset` after googling for similar issues.  Nothing seemed to improved the situation.

At this point, I'm stuck.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5829
