From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ratpoints: 2.2.2 -> 3.2.0
Date: Sun, 20 Dec 2026 00:49:47 +0000
Message-ID: <604870.patch.b79c49a3138b@nixpkgs.nixlore.dev>
In-Reply-To: <604870@nixpkgs.nixlore.dev>
References: <604870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604870/commits/b79c49a3138bbf225b5a9aca8f75f787cda4848b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/ratpoints/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/ratpoints/package.nix b/pkgs/by-name/ra/ratpoints/package.nix
index 18186315d4ab..a56117e5557c 100644
--- a/pkgs/by-name/ra/ratpoints/package.nix
+++ b/pkgs/by-name/ra/ratpoints/package.nix
@@ -8,11 +8,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "ratpoints";
-  version = "2.2.2";
+  version = "3.2.0";
 
   src = fetchurl {
     url = "https://www.mathe2.uni-bayreuth.de/stoll/programs/ratpoints-${finalAttrs.version}.tar.gz";
-    hash = "sha256-2A4VIhkKHhIvey3i78Je+qyQf1XzdjXY2t3Q0Yqv/ZM=";
+    hash = "sha256-tnnTWhhG2RfkTpom9WCzdM62vdGlYceeHYAQ9B5vn4A=";
   };
 
   enableParallelBuilding = true;
