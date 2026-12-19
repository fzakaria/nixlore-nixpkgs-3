From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.eightyone: 0-unstable-2026-04-20 -> 0-unstable-2026-12-14
Date: Sat, 19 Dec 2026 04:15:38 +0000
Message-ID: <604509.patch.bd98050daed5@nixpkgs.nixlore.dev>
In-Reply-To: <604509@nixpkgs.nixlore.dev>
References: <604509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604509/commits/bd98050daed577bfb371e2fda1528c66007de814
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/eightyone.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/eightyone.nix b/pkgs/by-name/li/libretroPackages/cores/eightyone.nix
index d249284baa13..c7ba96f08379 100644
--- a/pkgs/by-name/li/libretroPackages/cores/eightyone.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/eightyone.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "81";
-  version = "0-unstable-2026-04-20";
+  version = "0-unstable-2026-12-14";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "81-libretro";
-    rev = "fa7094910d040baa5fd8b11dbf6a1a618330ecd9";
-    hash = "sha256-TuAx8frehC9h+s77xcigydMxvHXLzIc/q1y4vK8/WuI=";
+    rev = "23d3c04f6b0ad608a70a6a958aa2164952a35444";
+    hash = "sha256-/5SC7RVYZeG3iwdHn58LabtY5pHMMWOAD8Nuw5Deo7s=";
   };
 
   meta = {
