From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.mame2003-plus: 0-unstable-2026-12-10 -> 0-unstable-2026-12-22
Date: Tue, 22 Dec 2026 01:20:04 +0000
Message-ID: <605797.patch.c40849e5ea5b@nixpkgs.nixlore.dev>
In-Reply-To: <605797@nixpkgs.nixlore.dev>
References: <605797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605797/commits/c40849e5ea5b9f45ec5f4ef22e94c7ddb83742b8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/mame2003-plus.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/mame2003-plus.nix b/pkgs/by-name/li/libretroPackages/cores/mame2003-plus.nix
index c5f14c80fe8a..e6a2de1f8858 100644
--- a/pkgs/by-name/li/libretroPackages/cores/mame2003-plus.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/mame2003-plus.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "mame2003-plus";
-  version = "0-unstable-2026-12-10";
+  version = "0-unstable-2026-12-22";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "mame2003-plus-libretro";
-    rev = "cc209dad7fdb56bf66adde3f3cd93588a062d25c";
-    hash = "sha256-VUnwjTzPXDMyA+scWWBFb1OZaznv81QZCaa42P3qIp4=";
+    rev = "b2027c0a735c9eabfaeaf11d1b7a24c654c3f2fb";
+    hash = "sha256-iJnBX9KKwMfRQvatmjkRbUOH/Ep7i37vLN8nxMk2AVA=";
   };
 
   makefile = "Makefile";
