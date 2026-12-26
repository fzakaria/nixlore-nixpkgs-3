From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.ktextaddons: 2.3.0 -> 2.3.1
Date: Sat, 26 Dec 2026 13:59:38 +0000
Message-ID: <607647.patch.bc710241b6c9@nixpkgs.nixlore.dev>
In-Reply-To: <607647@nixpkgs.nixlore.dev>
References: <607647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607647/commits/bc710241b6c9156e59f40d8c05a340b74c8d5404
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/misc/ktextaddons/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/kde/misc/ktextaddons/default.nix b/pkgs/kde/misc/ktextaddons/default.nix
index d421ed161221..66b8f5f846d5 100644
--- a/pkgs/kde/misc/ktextaddons/default.nix
+++ b/pkgs/kde/misc/ktextaddons/default.nix
@@ -8,11 +8,11 @@
 }:
 mkKdeDerivation rec {
   pname = "ktextaddons";
-  version = "2.3.0";
+  version = "2.3.1";
 
   src = fetchurl {
     url = "mirror://kde/stable/ktextaddons/ktextaddons-${version}.tar.xz";
-    hash = "sha256-26YMWHLmsxl7TjQnypUumvfQcX/2UDrFLCp1Yv9ivDQ=";
+    hash = "sha256-k9KGYmx1psS+dujyWZpT0L0wku+4+hWlYeLtqp84Hjo=";
   };
 
   extraBuildInputs = [
