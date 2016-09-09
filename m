From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VirtualBox nixos guest missing 3D acceleration
Date: Fri, 09 Sep 2016 07:35:38 +0000
Message-ID: <18457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18457
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In NixOS 16.03 I enable VirtualBox guest additions (virtualization.virtualbox.guest.enable = true) and I properly get Direct Rendering in X.org but it still uses the swrast GL code. In VirtualBox I do enable "3D acceleration" but I guess there should be some userlib in the guest that makes GL go through the vm for the acceleration.

Does anybody know how to get this 3d acceleration?

Thank you.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18457
