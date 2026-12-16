From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.x1: 0-unstable-2026-08-23 -> 0-unstable-2026-12-13
Date: Wed, 16 Dec 2026 18:28:17 +0000
Message-ID: <603329.patch.69e24ee054ec@nixpkgs.nixlore.dev>
In-Reply-To: <603329@nixpkgs.nixlore.dev>
References: <603329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603329/commits/69e24ee054ec05d574612a155261e18b3462b0f6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/x1.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/x1.nix b/pkgs/by-name/li/libretroPackages/cores/x1.nix
index 6a76f6874dbb..91a4f9468f75 100644
--- a/pkgs/by-name/li/libretroPackages/cores/x1.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/x1.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "x1";
-  version = "0-unstable-2026-08-23";
+  version = "0-unstable-2026-12-13";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "xmil-libretro";
-    rev = "3106aa54ffb244cca4019a6e95dacaa698781bc3";
-    hash = "sha256-uOb4Fxm2Oo8XD0at0QRAzeYJnAVHfieeWRZ60LH5dnY=";
+    rev = "b04001664e6f2620e04bc5408b3decda4a185f54";
+    hash = "sha256-FPJpsrqdS4sD7PV9y2FvruiLEMpqtFOxPg9xJChwRrM=";
   };
 
   sourceRoot = "source";
