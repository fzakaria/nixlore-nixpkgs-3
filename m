From: "MoshPitCodes" <MoshPitCodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos graphical install ISO results in black screen on vmware workstation
Date: Sat, 22 Jun 2024 11:13:13 +0000
Message-ID: <16569.c2183983307@nixpkgs.nixlore.dev>
In-Reply-To: <16569@nixpkgs.nixlore.dev>
References: <16569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16569#issuecomment-2183983307
X-GitHub-Login: MoshPitCodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can anyone confirm that this issue is back with NixOS 24.05 graphical install and VMWare Workstation 17.5.2? VM Config as follows:

4 CPUs with 2 cores each
16GB RAM
3D Acceleration 8GB
Boot Mode UEFI, no secure boot
Side Channel Mitigations disabled
250GB SSD NVMe
Guest OS config: Linux, Other Linux 6.x kernel 64-bit

I have been trying for days now and the non-graphical install just works fine. Even just booting into the graphical ISO (I can get to the point where the Nix logo is shown with a throbber), I only get a blackscreen with the mouse pointer displayed (but not reacting to inputs). VMWare process is running fine, other OS (Windows, Linux) work fine. 

Any information would be very much appreciated!


**EDIT:
ISO used: nixos-gnome-24.05.1695.dd457de7e08c-x86_64-linux.iso
Underlying hardware: 13700k, 32GB DDR5 5200, NVMe SSDs, 1GBit Ethernet/ISP
VMWare Workstation version: 17.5.2 build-23775571
