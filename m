From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS 15.09 ISO images cannot be mounted under Mac OS
Date: Wed, 11 Nov 2015 15:11:49 +0000
Message-ID: <10970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10970
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason i cannot boot my partition with NixOS 14.12 anymore (after i have reinstalled Mac OS on another partition), so i wanted to reinstall NixOS.

I have downloaded the minimal ISO image of 15.09 and tried to create a bootable USB drive (for (U)EFI MacBook) as i had done before: by mounting the ISO image and dragging and dropping its contents to a properly formatted USB drive labelled `NIXOS_ISO`.

However, clicking on the ISO image of 15.09 (under Mac OS) failed to mount it and opened a window of DiskImageMounter with a warning: "nixos-minimal-15.09-... no mountable file system". The same operation works fine with ISO images of 14.12.

Can this be fixed? Should i maybe follow a different procedure to create a bootable NixOS USB drive?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10970
