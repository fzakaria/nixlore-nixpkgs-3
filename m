From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.swanstation: 0-unstable-2026-10-24 -> 0-unstable-2026-12-13
Date: Tue, 15 Dec 2026 03:27:22 +0000
Message-ID: <602625.patch.3f616c35b781@nixpkgs.nixlore.dev>
In-Reply-To: <602625@nixpkgs.nixlore.dev>
References: <602625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602625/commits/3f616c35b78154259f2ef957ea449976dc92c695
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/swanstation.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/swanstation.nix b/pkgs/by-name/li/libretroPackages/cores/swanstation.nix
index cc9d102bd4b8..a3015acfc5f0 100644
--- a/pkgs/by-name/li/libretroPackages/cores/swanstation.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/swanstation.nix
@@ -6,13 +6,13 @@
 }:
 mkLibretroCore {
   core = "swanstation";
-  version = "0-unstable-2026-10-24";
+  version = "0-unstable-2026-12-13";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "swanstation";
-    rev = "631f0fb31b809e0f889d7c551fe695788e39c1d3";
-    hash = "sha256-m6ImnlrdWplX6aRektSve+vHkCJ1nY7bnqQPYSY0+c8=";
+    rev = "c79458aa0b1ec2b19705e4d1f2a9971db9b2590e";
+    hash = "sha256-/CB9/PHXuEaL/8iEXCXuU9zaxIq8UnErIts1YF6vNDc=";
   };
 
   extraNativeBuildInputs = [ cmake ];
