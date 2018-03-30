From: "kiloreux" <kiloreux@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Added libaom
Date: Fri, 30 Mar 2018 10:10:58 +0000
Message-ID: <38117.patch.d5ac25ee0e25@nixpkgs.nixlore.dev>
In-Reply-To: <38117@nixpkgs.nixlore.dev>
References: <38117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38117/commits/d5ac25ee0e25cffbdd100b7fc03c0e19a39910e7
X-GitHub-Login: kiloreux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 79145b7f996e..a2be52c9fce8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9569,6 +9569,8 @@ with pkgs;
 
   libantlr3c = callPackage ../development/libraries/libantlr3c {};
 
+  libaom = callPackage ../development/libraries/libaom { };
+  
   libappindicator-gtk2 = callPackage ../development/libraries/libappindicator { gtkVersion = "2"; };
   libappindicator-gtk3 = callPackage ../development/libraries/libappindicator { gtkVersion = "3"; };
 
