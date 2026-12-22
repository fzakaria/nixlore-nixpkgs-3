From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.puae: 0-unstable-2026-12-02 -> 0-unstable-2026-12-14
Date: Tue, 22 Dec 2026 22:57:26 +0000
Message-ID: <606192.patch.abaf2732f0ec@nixpkgs.nixlore.dev>
In-Reply-To: <606192@nixpkgs.nixlore.dev>
References: <606192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606192/commits/abaf2732f0ec70c31a0ca1aca5291513b2d2dd4e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/puae.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/puae.nix b/pkgs/by-name/li/libretroPackages/cores/puae.nix
index dcdd88e37afc..a40e720fdd36 100644
--- a/pkgs/by-name/li/libretroPackages/cores/puae.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/puae.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "puae";
-  version = "0-unstable-2026-12-02";
+  version = "0-unstable-2026-12-14";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "libretro-uae";
-    rev = "f239f06419b39829881cd3b4d4511ea4a54df4a3";
-    hash = "sha256-+hEo6B42Bdvx4+IPHdDXJanMMevdzkc9b/7m1J8wIVA=";
+    rev = "cf9ae8b26fdb9a8c81f49cb4cc2345df9e758c53";
+    hash = "sha256-SGYfzg+j5FA1ypUazisotEB4o37kSDck1no80JzDetU=";
   };
 
   makefile = "Makefile";
