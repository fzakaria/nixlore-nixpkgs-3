From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.fbneo: 0-unstable-2026-12-11 -> 0-unstable-2026-12-21
Date: Wed, 23 Dec 2026 04:32:06 +0000
Message-ID: <606270.patch.e0c28c977a6c@nixpkgs.nixlore.dev>
In-Reply-To: <606270@nixpkgs.nixlore.dev>
References: <606270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606270/commits/e0c28c977a6c6bfa925d5f756e8c643e4ad05119
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/fbneo.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/fbneo.nix b/pkgs/by-name/li/libretroPackages/cores/fbneo.nix
index 0cadd4ed7821..b095a1af5df8 100644
--- a/pkgs/by-name/li/libretroPackages/cores/fbneo.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/fbneo.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "fbneo";
-  version = "0-unstable-2026-12-11";
+  version = "0-unstable-2026-12-21";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "fbneo";
-    rev = "9ca62cec02f6b9a59213bfb510ab42951c1d27a3";
-    hash = "sha256-5jLHG5EBTW21b5vK0Q+NwKyXLIXS09OyfvJ8C2b/CeI=";
+    rev = "88e7f4a5966d1f5f6e9a6ea889c406dce7b3d4ab";
+    hash = "sha256-D8bvyKJRa3Izf4qWqttrgLW5gUwjNq8+S6hW458/1Xk=";
   };
 
   makefile = "Makefile";
