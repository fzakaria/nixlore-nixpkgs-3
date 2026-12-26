From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.vba-next: 0-unstable-2026-11-26 -> 0-unstable-2026-12-26
Date: Sat, 26 Dec 2026 20:51:42 +0000
Message-ID: <607765.patch.dae1cdfdaff5@nixpkgs.nixlore.dev>
In-Reply-To: <607765@nixpkgs.nixlore.dev>
References: <607765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607765/commits/dae1cdfdaff5fdb7bd0dc3d18a8654c6ed846ea9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/vba-next.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/vba-next.nix b/pkgs/by-name/li/libretroPackages/cores/vba-next.nix
index 6dfc374a6776..4743d7e098df 100644
--- a/pkgs/by-name/li/libretroPackages/cores/vba-next.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/vba-next.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "vba-next";
-  version = "0-unstable-2026-11-26";
+  version = "0-unstable-2026-12-26";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "vba-next";
-    rev = "3368846492beb2632d8d6b013582abb3b720689e";
-    hash = "sha256-1DnCOzyutmDQ3NKYwfdqqK7uTFOujpHkgTu94ZkY+tM=";
+    rev = "0f27650e0fbd89384053528a53a20bb39691c75d";
+    hash = "sha256-lBsN7fYpFnzLyTKjYqdTMVMnETlddSzcWj2JPs0Of24=";
   };
 
   meta = {
