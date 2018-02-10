From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 55/55] Add TODOs
Date: Sat, 10 Feb 2018 22:15:43 +0000
Message-ID: <34823.patch.828b739b3b0e@nixpkgs.nixlore.dev>
In-Reply-To: <34823@nixpkgs.nixlore.dev>
References: <34823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34823/commits/828b739b3b0ee169bc90cd7a7ef3ad9a2baa2dbe
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/vms.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/vms.nix b/nixos/modules/virtualisation/vms.nix
index e7b1e8437a79..e1776c83218a 100644
--- a/nixos/modules/virtualisation/vms.nix
+++ b/nixos/modules/virtualisation/vms.nix
@@ -2,7 +2,11 @@
 
 with lib;
 
-# TODO: switch to mode=proxy
+# TODO: check this actually fits RFC
+# TODO: service start => generates image if need be => boot on kernel+initrd
+# from host fs => guest waits in initrd with a predefined ssh key => host sends
+# closure and tells the guest to boot with the right configuration => guest
+# boots => guest spawns sshd with the same predefined ssh key
 # TODO: forward resolv.conf via 9pfs, cp -L it at start and reload of service
 # TODO: see what happens when a VM addition changes the IP addresses of other VMs
 
