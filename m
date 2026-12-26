From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.vecx: 0-unstable-2026-10-16 -> 0-unstable-2026-12-25
Date: Sat, 26 Dec 2026 06:41:53 +0000
Message-ID: <607538.patch.53dad1fa88c3@nixpkgs.nixlore.dev>
In-Reply-To: <607538@nixpkgs.nixlore.dev>
References: <607538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607538/commits/53dad1fa88c38a63aa1138901491321eb2563f36
X-GitHub-Login: r-ryantm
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
