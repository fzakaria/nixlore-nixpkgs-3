From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.mgba: 0-unstable-2026-12-01 -> 0-unstable-2026-12-08
Date: Wed, 16 Dec 2026 08:26:21 +0000
Message-ID: <603102.patch.6f394d6c0a5d@nixpkgs.nixlore.dev>
In-Reply-To: <603102@nixpkgs.nixlore.dev>
References: <603102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603102/commits/6f394d6c0a5d4b6fcc9d66677bf5f55f6f2face1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/mgba.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/mgba.nix b/pkgs/by-name/li/libretroPackages/cores/mgba.nix
index 3d565c214844..1e325c328de8 100644
--- a/pkgs/by-name/li/libretroPackages/cores/mgba.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/mgba.nix
@@ -6,13 +6,13 @@
 }:
 mkLibretroCore {
   core = "mgba";
-  version = "0-unstable-2026-12-01";
+  version = "0-unstable-2026-12-08";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "mgba";
-    rev = "1cf9aba08f86ce07e855cb255bfc254c56e24cd8";
-    hash = "sha256-AOzEKC47/ogD1s+brPIKTDwL4ZxXRHJxK0unrjGbSB0=";
+    rev = "0756cfb071bf1031b60777cfa02efa360a015c32";
+    hash = "sha256-/yo07LKkWrsW5YkskjX+iJC2wuGaixYZ8MN1wuBVO44=";
   };
 
   extraNativeBuildInputs = [ cmake ];
