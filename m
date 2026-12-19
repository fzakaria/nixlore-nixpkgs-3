From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro-shaders-slang: 0-unstable-2026-12-04 -> 0-unstable-2026-12-13
Date: Sat, 19 Dec 2026 13:05:10 +0000
Message-ID: <604646.patch.ca98ba9e76ff@nixpkgs.nixlore.dev>
In-Reply-To: <604646@nixpkgs.nixlore.dev>
References: <604646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604646/commits/ca98ba9e76ff42714d8b3041273afef678b02cca
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretro-shaders-slang/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretro-shaders-slang/package.nix b/pkgs/by-name/li/libretro-shaders-slang/package.nix
index 1e723205d5e9..7f95d6a30c39 100644
--- a/pkgs/by-name/li/libretro-shaders-slang/package.nix
+++ b/pkgs/by-name/li/libretro-shaders-slang/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "libretro-shaders-slang";
-  version = "0-unstable-2026-12-04";
+  version = "0-unstable-2026-12-13";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "slang-shaders";
-    rev = "04d615b86b236e391a12306cb5feefc68d408e3c";
-    hash = "sha256-tS4KkI9DiL1LO91EGEc65C81zZ1UKizrjjWL7bfWOSg=";
+    rev = "3f4b8a3570d77de3f954effe053f62e855350885";
+    hash = "sha256-fU0GPjavlyaoTeRi7KBAGnjTMO51tpijH7XY3gFghvE=";
   };
 
   dontConfigure = true;
