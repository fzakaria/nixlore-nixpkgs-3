From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] libretro.vba-next: 0-unstable-2026-11-26 -> 0-unstable-2026-12-26
Date: Fri, 18 Dec 2026 23:04:13 +0000
Message-ID: <604439.patch.0590ee964b37@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/0590ee964b370d0345831b2964e1861d99c1a9f7
X-GitHub-Login: Merded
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
