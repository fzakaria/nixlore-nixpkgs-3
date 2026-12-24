From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.atari800: 0-unstable-2026-11-28 -> 0-unstable-2026-12-23
Date: Thu, 24 Dec 2026 09:05:17 +0000
Message-ID: <606822.patch.83bd9ebecc32@nixpkgs.nixlore.dev>
In-Reply-To: <606822@nixpkgs.nixlore.dev>
References: <606822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606822/commits/83bd9ebecc32b66a395fff3006a59f893901caf8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/atari800.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/atari800.nix b/pkgs/by-name/li/libretroPackages/cores/atari800.nix
index fe433f2e275c..46bf4593b4a6 100644
--- a/pkgs/by-name/li/libretroPackages/cores/atari800.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/atari800.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore rec {
   core = "atari800";
-  version = "0-unstable-2026-11-28";
+  version = "0-unstable-2026-12-23";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "libretro-atari800";
-    rev = "87ed799f7c7f4366f4253169a1cddc7efb9ab80d";
-    hash = "sha256-6jb9g/BYN69fV23iFqlTh9cP0kRoQnE6nyw45DrZhfM=";
+    rev = "6e9be66945185083ad5eb58c19c22383a54b9f41";
+    hash = "sha256-AjV3157aB7q2r3+HqMuZczp/jdJaP8IAYJGkYls4czM=";
   };
 
   makefile = "Makefile";
