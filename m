From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.dosbox-pure: 0-unstable-2026-12-05 -> 0-unstable-2026-12-18
Date: Sun, 27 Dec 2026 05:00:37 +0000
Message-ID: <607920.patch.843a081a9fd7@nixpkgs.nixlore.dev>
In-Reply-To: <607920@nixpkgs.nixlore.dev>
References: <607920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607920/commits/843a081a9fd77801bf947760becdaaa990143075
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/dosbox-pure.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/dosbox-pure.nix b/pkgs/by-name/li/libretroPackages/cores/dosbox-pure.nix
index 0f25452ef4f2..8baa199f6c8e 100644
--- a/pkgs/by-name/li/libretroPackages/cores/dosbox-pure.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/dosbox-pure.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "dosbox-pure";
-  version = "0-unstable-2026-12-05";
+  version = "0-unstable-2026-12-18";
 
   src = fetchFromCodeberg {
     owner = "schelling";
     repo = "dosbox-pure";
-    rev = "34362414999c5cf55e1481d93c3332d460df539d";
-    hash = "sha256-JH/WleObiEanxGvP1jp7wgLe01Im1xN/zisEPxWQV54=";
+    rev = "9f829672c0260b2cf0171a2fd2a297ae85a7dc51";
+    hash = "sha256-T4L9zVlcFfteSLBrYQm2rvI+j0knmRLGCKKUNHUIsjo=";
   };
 
   hardeningDisable = [ "format" ];
