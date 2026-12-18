From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.dolphin: 0-unstable-2026-12-03 -> 0-unstable-2026-12-13
Date: Fri, 18 Dec 2026 13:31:41 +0000
Message-ID: <604214.patch.45bffb7dd10c@nixpkgs.nixlore.dev>
In-Reply-To: <604214@nixpkgs.nixlore.dev>
References: <604214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604214/commits/45bffb7dd10c30ee199767f1f4d93e0ce5b3638a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/dolphin.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/dolphin.nix b/pkgs/by-name/li/libretroPackages/cores/dolphin.nix
index 181cbce0c973..4ac191cfd291 100644
--- a/pkgs/by-name/li/libretroPackages/cores/dolphin.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/dolphin.nix
@@ -20,13 +20,13 @@
 }:
 mkLibretroCore {
   core = "dolphin";
-  version = "0-unstable-2026-12-03";
+  version = "0-unstable-2026-12-13";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "dolphin";
-    rev = "ef51acdf9160f57da0222c2f9a705b685b5690a5";
-    hash = "sha256-GbiLsy574lEZwmcWCbczSReEmZMKiVFlDIp5gk5Lze0=";
+    rev = "255dd775a7b32dd3f92fb6f82a82d2bcf93f8bc0";
+    hash = "sha256-wS3X13pXUuv9XKPa6CuF20FsbAEOJjkjdObMM2AOfaw=";
     fetchSubmodules = true;
   };
 
