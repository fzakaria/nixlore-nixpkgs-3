From: "Boosted-Bonobo" <243080157+Boosted-Bonobo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libtorrent-rasterbar-1_2_x: 1.2.19 -> 1.2.20
Date: Mon, 28 Dec 2026 14:46:23 +0000
Message-ID: <608520.patch.88bcb0bb184d@nixpkgs.nixlore.dev>
In-Reply-To: <608520@nixpkgs.nixlore.dev>
References: <608520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608520/commits/88bcb0bb184de34ae150a701b1f8e8818fd51739
X-GitHub-Login: Boosted-Bonobo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libtorrent-rasterbar-1_2_x/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libtorrent-rasterbar-1_2_x/package.nix b/pkgs/by-name/li/libtorrent-rasterbar-1_2_x/package.nix
index 31257990f36d..214498b2717a 100644
--- a/pkgs/by-name/li/libtorrent-rasterbar-1_2_x/package.nix
+++ b/pkgs/by-name/li/libtorrent-rasterbar-1_2_x/package.nix
@@ -14,7 +14,7 @@
 }:
 
 let
-  version = "1.2.19";
+  version = "1.2.20";
 
   # Make sure we override python, so the correct version is chosen
   # for the bindings, if overridden
@@ -42,8 +42,8 @@ stdenv.mkDerivation {
   src = fetchFromGitHub {
     owner = "arvidn";
     repo = "libtorrent";
-    rev = "v${version}";
-    hash = "sha256-HkpaOCBL+0Kc7M9DmnW2dUGC+b60a7n5n3i1SyRfkb4=";
+    tag = "v${version}";
+    hash = "sha256-ImiCxOXIBXJ0L2NdPCVUUd73y6/OekwQZcjChVANc1M=";
   };
 
   enableParallelBuilding = true;
