From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.freeintv: 0-unstable-2026-11-28 -> 0-unstable-2026-12-15
Date: Wed, 23 Dec 2026 22:27:03 +0000
Message-ID: <606674.patch.0ba297a47780@nixpkgs.nixlore.dev>
In-Reply-To: <606674@nixpkgs.nixlore.dev>
References: <606674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606674/commits/0ba297a477803c57fa98c776d1aec54b688ce3d2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/freeintv.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/freeintv.nix b/pkgs/by-name/li/libretroPackages/cores/freeintv.nix
index 74d1a719c8d3..de86b9c13e74 100644
--- a/pkgs/by-name/li/libretroPackages/cores/freeintv.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/freeintv.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "freeintv";
-  version = "0-unstable-2026-11-28";
+  version = "0-unstable-2026-12-15";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "freeintv";
-    rev = "23fdc03330c31dc7c866ef216a74baf25e4095e5";
-    hash = "sha256-k+u1ybQZtCjhsY3B2Rh3xVvge767QOUW9Xh+wZByr+E=";
+    rev = "73d7dc863e0cadc798c0cdf110901dd0a0ed8c36";
+    hash = "sha256-ogWzrf+U6ZVc0nrUQkjq1Aa1DROH2u3Ib9iIKSgc+rs=";
   };
 
   makefile = "Makefile";
