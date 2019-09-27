From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Expose installer ISO's with a newer kernel
Date: Fri, 27 Sep 2019 18:59:35 +0000
Message-ID: <69687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69687
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Spending some time #nixos freenode, I've noticed people regularly have this issue with the installer ISO not starting because the kernel doesn't have support for their hardware.
Here's a support request that reached us recently  #69583. 

So usually to help people I find a download link on hydra like
* https://hydra.nixos.org/build/100951153/download/1/nixos-minimal-new-kernel-19.09beta181.64e38f246ae-x86_64-linux.iso

But the NixOS website has no links for people to easily find it, it's also not part of the channel.

We also have other configurations available
* https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/installer/cd-dvd/sd-image-aarch64-new-kernel.nix
* https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/installer/cd-dvd/installation-cd-graphical-kde-new-kernel.nix

It appears the graphical images aren't built at all.

Because I've had to direct people to those links so many times I think we should expose all of these images.

The details of this I'm not sure about, but I can say that it does for sure help __someone__.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/69687
