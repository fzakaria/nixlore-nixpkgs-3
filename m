From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.mame: 0-unstable-2026-12-11 -> 0-unstable-2026-12-18
Date: Wed, 23 Dec 2026 04:31:18 +0000
Message-ID: <606269.patch.0d84d82237d9@nixpkgs.nixlore.dev>
In-Reply-To: <606269@nixpkgs.nixlore.dev>
References: <606269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606269/commits/0d84d82237d9ce21522d4add02bf307b4ca5249e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/mame.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/mame.nix b/pkgs/by-name/li/libretroPackages/cores/mame.nix
index 45c4372a069b..7f2c7db752e0 100644
--- a/pkgs/by-name/li/libretroPackages/cores/mame.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/mame.nix
@@ -9,13 +9,13 @@
 }:
 mkLibretroCore {
   core = "mame";
-  version = "0-unstable-2026-12-11";
+  version = "0-unstable-2026-12-18";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "mame";
-    rev = "b92ba3f8e9dbff96d7fcaa39b66e86ba99c0c938";
-    hash = "sha256-xILPjKuOlvX84b7wXvQp5joLXg46BB9yR6wPyOniSDU=";
+    rev = "cc989eb6a2682f4f49ed968cfe24176714c933bf";
+    hash = "sha256-MNiZi2ecCgB809Wa36K3gZyWg0bzGisKHKdSZXeUtJQ=";
     fetchSubmodules = true;
   };
 
