From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.fmsx: 0-unstable-2026-09-26 -> 0-unstable-2026-12-25
Date: Sun, 27 Dec 2026 04:47:18 +0000
Message-ID: <607915.patch.d10763db9d05@nixpkgs.nixlore.dev>
In-Reply-To: <607915@nixpkgs.nixlore.dev>
References: <607915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607915/commits/d10763db9d05a0ed4a212cfeb1204b798b1b8446
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/fmsx.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/fmsx.nix b/pkgs/by-name/li/libretroPackages/cores/fmsx.nix
index 7cd930deb2a6..514bccbea85a 100644
--- a/pkgs/by-name/li/libretroPackages/cores/fmsx.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/fmsx.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "fmsx";
-  version = "0-unstable-2026-09-26";
+  version = "0-unstable-2026-12-25";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "fmsx-libretro";
-    rev = "4de11755ce4f196ac1c8a7bb20bb4eccbc87a7d4";
-    hash = "sha256-yv/NizFz6m7j6PVY+S6egN9837Dq8YGZ3AWk3sRdOmg=";
+    rev = "5c468ef2972ae74f20b14e9840f470f3e977b0ca";
+    hash = "sha256-YzitxFdqEQmF2C7Iz448ar6FrcYKEjqoq6PufCFPW0c=";
   };
 
   makefile = "Makefile";
