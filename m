From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro-shaders-slang: 0-unstable-2026-12-13 -> 0-unstable-2026-12-30
Date: Thu, 31 Dec 2026 21:33:44 +0000
Message-ID: <609965.patch.d2f9b35a48cf@nixpkgs.nixlore.dev>
In-Reply-To: <609965@nixpkgs.nixlore.dev>
References: <609965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609965/commits/d2f9b35a48cff81158c1bec8599a261d4a84f3d3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretro-shaders-slang/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretro-shaders-slang/package.nix b/pkgs/by-name/li/libretro-shaders-slang/package.nix
index 7f95d6a30c39..c0eb32d5ff6a 100644
--- a/pkgs/by-name/li/libretro-shaders-slang/package.nix
+++ b/pkgs/by-name/li/libretro-shaders-slang/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "libretro-shaders-slang";
-  version = "0-unstable-2026-12-13";
+  version = "0-unstable-2026-12-30";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "slang-shaders";
-    rev = "3f4b8a3570d77de3f954effe053f62e855350885";
-    hash = "sha256-fU0GPjavlyaoTeRi7KBAGnjTMO51tpijH7XY3gFghvE=";
+    rev = "b928704cf8fc74e815509045270bcdbbfce24b29";
+    hash = "sha256-80CVhQkkkQ/fy+z+h8u/s1/kZP3sYC2SVwcLk491I8w=";
   };
 
   dontConfigure = true;
