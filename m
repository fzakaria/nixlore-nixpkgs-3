From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] libretro.vecx: 0-unstable-2026-10-16 -> 0-unstable-2026-12-25
Date: Fri, 18 Dec 2026 23:04:12 +0000
Message-ID: <604439.patch.4b668ae7f6f7@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/4b668ae7f6f7198c7d01d66edc4250ffca3ba224
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/vecx.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/vecx.nix b/pkgs/by-name/li/libretroPackages/cores/vecx.nix
index 22cd9f852fbf..c90c70dfa7f3 100644
--- a/pkgs/by-name/li/libretroPackages/cores/vecx.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/vecx.nix
@@ -7,13 +7,13 @@
 }:
 mkLibretroCore {
   core = "vecx";
-  version = "0-unstable-2026-10-16";
+  version = "0-unstable-2026-12-25";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "libretro-vecx";
-    rev = "dccff5402a16d1ea7c112095a8e42632bf149506";
-    hash = "sha256-N6Erh5f3ASHa3cPyrugRb1AGRltF/AwWeEUAraSZ6UM=";
+    rev = "bbeb008965d2d80938339c86a08439b1eff736bf";
+    hash = "sha256-ex038IDavax839P/3NDy4R0bPPvHH4pQIOGQnUPjbcM=";
   };
 
   extraBuildInputs = [
