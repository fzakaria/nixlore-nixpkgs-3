From: "Nathan Bijnens" <nathan@nathan.gs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] Copy.com: fix module list
Date: Fri, 15 Aug 2014 18:39:31 +0000
Message-ID: <3617.patch.c0d5696ee8f7@nixpkgs.nixlore.dev>
In-Reply-To: <3617@nixpkgs.nixlore.dev>
References: <3617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3617/commits/c0d5696ee8f774145dc41e73d3f81cd2ab658b87
X-GitHub-Login: nathan-gs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 73b3eac5c892..1525f9ff6646 100755
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -186,10 +186,9 @@
   ./services/networking/btsync.nix
   ./services/networking/chrony.nix
   ./services/networking/cjdns.nix
-  ./services/networking/connman.nix
-  ./services/networking/copy-com.nix
   ./services/networking/cntlm.nix
   ./services/networking/connman.nix
+  ./services/networking/copy-com.nix
   ./services/networking/ddclient.nix
   ./services/networking/dhcpcd.nix
   ./services/networking/dhcpd.nix
