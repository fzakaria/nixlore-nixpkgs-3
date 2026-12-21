From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.ppsspp: 0-unstable-2026-12-10 -> 0-unstable-2026-12-21
Date: Mon, 21 Dec 2026 17:11:10 +0000
Message-ID: <605619.patch.631c3e879be4@nixpkgs.nixlore.dev>
In-Reply-To: <605619@nixpkgs.nixlore.dev>
References: <605619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605619/commits/631c3e879be48abe0eda9dadb1d0108a65856e72
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/ppsspp.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/ppsspp.nix b/pkgs/by-name/li/libretroPackages/cores/ppsspp.nix
index c8a83f8664a9..67a30b75b08d 100644
--- a/pkgs/by-name/li/libretroPackages/cores/ppsspp.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/ppsspp.nix
@@ -13,13 +13,13 @@
 }:
 mkLibretroCore {
   core = "ppsspp";
-  version = "0-unstable-2026-12-10";
+  version = "0-unstable-2026-12-21";
 
   src = fetchFromGitHub {
     owner = "hrydgard";
     repo = "ppsspp";
-    rev = "1b699cdef6ae720fcbc6de4b6d96646df31aa7f7";
-    hash = "sha256-fhNQP0Jq0WCObIwXWVsH2Z4Fx/inS0ECcdCDOddFTgM=";
+    rev = "ee224a78aaec4f103eb1fc0cc41f6273b3336f10";
+    hash = "sha256-A+FQbNGhnIX9Qeez5XDWnm9QZgOzgQfiNT+9GDYzt0A=";
     fetchSubmodules = true;
   };
 
