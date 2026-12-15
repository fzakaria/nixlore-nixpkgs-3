From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.dosbox-pure: 0-unstable-2026-12-04 -> 0-unstable-2026-12-05
Date: Tue, 15 Dec 2026 05:13:04 +0000
Message-ID: <602636.patch.5138b3665ec2@nixpkgs.nixlore.dev>
In-Reply-To: <602636@nixpkgs.nixlore.dev>
References: <602636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602636/commits/5138b3665ec23d31ea1b3e0f64148cf3894c43a9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/dosbox-pure.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/dosbox-pure.nix b/pkgs/by-name/li/libretroPackages/cores/dosbox-pure.nix
index 6107357c98d2..0f25452ef4f2 100644
--- a/pkgs/by-name/li/libretroPackages/cores/dosbox-pure.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/dosbox-pure.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "dosbox-pure";
-  version = "0-unstable-2026-12-04";
+  version = "0-unstable-2026-12-05";
 
   src = fetchFromCodeberg {
     owner = "schelling";
     repo = "dosbox-pure";
-    rev = "50152c7aca3e70b5e891b3ebe036aaa925556a3e";
-    hash = "sha256-4DctniDAY+Z2VQmhajkgTR2rE+0NbMcGEqlnVmOGEj8=";
+    rev = "34362414999c5cf55e1481d93c3332d460df539d";
+    hash = "sha256-JH/WleObiEanxGvP1jp7wgLe01Im1xN/zisEPxWQV54=";
   };
 
   hardeningDisable = [ "format" ];
