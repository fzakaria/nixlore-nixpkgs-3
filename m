From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.citra: 0-unstable-2026-09-20 -> 0-unstable-2026-12-14
Date: Thu, 17 Dec 2026 01:57:53 +0000
Message-ID: <603477.patch.57aed1d74493@nixpkgs.nixlore.dev>
In-Reply-To: <603477@nixpkgs.nixlore.dev>
References: <603477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603477/commits/57aed1d744931a8a73673b67b24d46ec6aa5ec97
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/citra.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/citra.nix b/pkgs/by-name/li/libretroPackages/cores/citra.nix
index 5d2963e8aea5..76d645047233 100644
--- a/pkgs/by-name/li/libretroPackages/cores/citra.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/citra.nix
@@ -9,13 +9,13 @@
 }:
 mkLibretroCore {
   core = "citra";
-  version = "0-unstable-2026-09-20";
+  version = "0-unstable-2026-12-14";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "citra";
-    rev = "a0483e9abe8134ae6b290cdca7d49cb77689f05b";
-    hash = "sha256-o0B/y2gMhZE+29LUmnXubQ6BJBDlU7ItqsYbQhylEFA=";
+    rev = "ffd1281b76c0bc1ef3f71c711eed8f2a2b8d1ad3";
+    hash = "sha256-OLrtXc63/TnE5SV6tJCqUoLgsm9r4e2Xfoh5FlJsom4=";
     fetchSubmodules = true;
   };
 
