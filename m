From: "ob7" <ob7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Manual networking on NixOS install
Date: Sun, 28 May 2017 15:52:54 +0000
Message-ID: <26186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26186
X-GitHub-Login: ob7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying to install NixOS on a virtual machine that is housed on a XenServer.
This means I boot the VM from the NixOS install disk, just like a normal hardware install, but before networking will work I have to manually bridge the network.

On Debian, I would simply edit the /etc/network/interfaces and /etc/resolv.conf files then restart the networking and I would be in business.

But on NixOS, I have no internet connection to start with.  I do not know where to find these usual files in order to manual connect the network.  If I add them to the configuration file for the installer I've booted into it cannot complete the rebuild as it wants an internet connection to do a nixos-rebuild with my manual network settings.

Any ideas?

My initial settings for Debian came from the server providers tutorial here:  http://docs.ovh.ca/en/guides-network-bridging.html

What I'm trying to achieve is the same thing that is achieved in the link above but for NixOS.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26186
