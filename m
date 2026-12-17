From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.opera: 0-unstable-2026-11-30 -> 0-unstable-2026-12-16
Date: Thu, 17 Dec 2026 07:34:25 +0000
Message-ID: <603550.patch.24f5747b9a25@nixpkgs.nixlore.dev>
In-Reply-To: <603550@nixpkgs.nixlore.dev>
References: <603550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603550/commits/24f5747b9a25c06af4d3faf09e3acd91657240a8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/opera.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/opera.nix b/pkgs/by-name/li/libretroPackages/cores/opera.nix
index d50cd4657ad2..f48bca1a6872 100644
--- a/pkgs/by-name/li/libretroPackages/cores/opera.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/opera.nix
@@ -6,13 +6,13 @@
 }:
 mkLibretroCore {
   core = "opera";
-  version = "0-unstable-2026-11-30";
+  version = "0-unstable-2026-12-16";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "opera-libretro";
-    rev = "973f5dd1b9a85b9631c837c3de91bfac976487c7";
-    hash = "sha256-MiV487u0oXiRr3v3dLa4ao9INHVj2z0eng2i3dkZKN8=";
+    rev = "ad9d717a44076282f059830ddf52f716bbd844d2";
+    hash = "sha256-GKrBszu+rJaeiciPrmOHZnRsnf0dG2K3/2o5kCfi47w=";
   };
 
   makefile = "Makefile";
