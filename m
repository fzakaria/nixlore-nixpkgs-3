From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.fceumm: 0-unstable-2026-11-22 -> 0-unstable-2026-12-25
Date: Fri, 25 Dec 2026 22:17:55 +0000
Message-ID: <607417.patch.960aeacd9ad8@nixpkgs.nixlore.dev>
In-Reply-To: <607417@nixpkgs.nixlore.dev>
References: <607417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607417/commits/960aeacd9ad853989282b7bc44859f9ce2277909
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/fceumm.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/fceumm.nix b/pkgs/by-name/li/libretroPackages/cores/fceumm.nix
index 78110b5974f6..884a8b150f63 100644
--- a/pkgs/by-name/li/libretroPackages/cores/fceumm.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/fceumm.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "fceumm";
-  version = "0-unstable-2026-11-22";
+  version = "0-unstable-2026-12-25";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "libretro-fceumm";
-    rev = "fb919fb6fa881aaa6279b765d480220579e5c606";
-    hash = "sha256-bK1f76/J0zdwTFlKc2Hs0bETDhT/SZf4E7WfYM6C1cM=";
+    rev = "73d65c2a7017675fad50b9a959d9dbe22254baa2";
+    hash = "sha256-hFZ6kWZH9r8WD0N2W38T7cb+qsK4ybww14m04271JPI=";
   };
 
   meta = {
