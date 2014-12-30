From: =?utf-8?q?=E5=AE=8B=E6=96=87=E6=AD=A6?= <iyzsong@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] miniupnpc: update to 1.9
Date: Tue, 30 Dec 2014 04:45:20 +0000
Message-ID: <5506.patch.c8db11381bbf@nixpkgs.nixlore.dev>
In-Reply-To: <5506@nixpkgs.nixlore.dev>
References: <5506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5506/commits/c8db11381bbf9171fd0e93212ccb535f707126fe
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/miniupnpc/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/miniupnpc/default.nix b/pkgs/tools/networking/miniupnpc/default.nix
index 3cd35073be6e..5a0d44521d80 100644
--- a/pkgs/tools/networking/miniupnpc/default.nix
+++ b/pkgs/tools/networking/miniupnpc/default.nix
@@ -1,11 +1,11 @@
 { stdenv, fetchurl }:
 
 stdenv.mkDerivation rec {
-  name = "miniupnpc-1.7";
+  name = "miniupnpc-1.9";
 
   src = fetchurl {
-    url = "http://miniupnp.free.fr/files/download.php?file=${name}.tar.gz";
-    sha256 = "0dv3mz4yikngmlnrnmh747mlgbbpijryw03wcs8g4jwvprb29p8n";
+    url = "http://miniupnp.free.fr/files/${name}.tar.gz";
+    sha256 = "0r24jdqcyf839n30ppimdna0hvybscyziaad7ng99fw0x19y88r9";
   };
 
   installFlags = "PREFIX=$(out) INSTALLPREFIX=$(out)";
