From: "ThomasWaldmann" <ThomasWaldmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS VM window too big to fit on physical screen
Date: Sun, 25 Dec 2016 05:30:25 +0000
Message-ID: <21402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21402
X-GitHub-Login: ThomasWaldmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was playing with Qubes OS and tried to install NixOS 16.09 into a VM there.

Used the graphical installer:

1. with defaults. After booting from the ISO, when one has to fdisk/mkfs/configure one gets a NixOS VM window that is higher than the physical screen (> 768px).
2. with "nomodeset". same thing.
3. with vga=0 on kernel commandline. same thing (it starts ok, but later switches to another mode).

The window can not be resized, so there is no chance seeing the bottom lines of the shell == where one usually inputs stuff, where nano UI asks when saving stuff, ...

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21402
