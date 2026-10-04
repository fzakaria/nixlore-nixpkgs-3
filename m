From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/52] libretro.theodore: 0-unstable-2026-08-17 -> 0-unstable-2026-12-18
Date: Sun, 04 Oct 2026 18:44:03 +0000
Message-ID: <570239.patch.357e079cb25c@nixpkgs.nixlore.dev>
In-Reply-To: <570239@nixpkgs.nixlore.dev>
References: <570239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570239/commits/357e079cb25cbc9cf3751d3258f2e2b3e57fcc4d
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/theodore.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/theodore.nix b/pkgs/by-name/li/libretroPackages/cores/theodore.nix
index 92a0a3ae00f7..cfc0cc32d4a1 100644
--- a/pkgs/by-name/li/libretroPackages/cores/theodore.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/theodore.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "theodore";
-  version = "0-unstable-2026-08-17";
+  version = "0-unstable-2026-12-18";
 
   src = fetchFromGitHub {
     owner = "Zlika";
     repo = "theodore";
-    rev = "4d469ce0f71ee046ceb78cdbf8e9f18364aaa918";
-    hash = "sha256-5QSbU35DrjwyJnVG5Fsy8VXTJiXuHU3iOmyD8/yzQX8=";
+    rev = "5d3cf97e91efd7c3ce0e297d187d65a4a7bac106";
+    hash = "sha256-EA9MmHORk2HfuwxjjavF50i2CnJDuKFubeFkmhuA+6o=";
     fetchSubmodules = true;
   };
 
