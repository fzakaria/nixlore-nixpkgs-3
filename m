From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flrig: 2.0.12 -> 2.1.00
Date: Thu, 31 Dec 2026 06:44:36 +0000
Message-ID: <609721.patch.84666675242b@nixpkgs.nixlore.dev>
In-Reply-To: <609721@nixpkgs.nixlore.dev>
References: <609721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609721/commits/84666675242b831b6692cd5bcfb9d37e3362540e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flrig/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/flrig/package.nix b/pkgs/by-name/fl/flrig/package.nix
index 0e39a0ccb4a8..d603886ffa6d 100644
--- a/pkgs/by-name/fl/flrig/package.nix
+++ b/pkgs/by-name/fl/flrig/package.nix
@@ -9,12 +9,12 @@
 }:
 
 stdenv.mkDerivation rec {
-  version = "2.0.12";
+  version = "2.1.00";
   pname = "flrig";
 
   src = fetchurl {
     url = "mirror://sourceforge/fldigi/flrig-${version}.tar.gz";
-    hash = "sha256-wW3AB7aOe+Xas2M4EIXQvFyIQpBhFuzZ4W7nXJ1azL8=";
+    hash = "sha256-NCh1iNHL/wgVE6wdVKkRiYpr/eOlyjvYgfgGdwTxShI=";
   };
 
   buildInputs = [
