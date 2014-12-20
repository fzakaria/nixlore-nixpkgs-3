From: "Gavin Rogers" <gavin.m.rogers@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] fixed typo
Date: Sat, 20 Dec 2014 21:44:46 +0000
Message-ID: <5418.patch.1e685040fcba@nixpkgs.nixlore.dev>
In-Reply-To: <5418@nixpkgs.nixlore.dev>
References: <5418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5418/commits/1e685040fcba8510305e7e49d305aedae59ba812
X-GitHub-Login: gavinrogers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gmpy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/gmpy/default.nix b/pkgs/development/python-modules/gmpy/default.nix
index e8fec6b7bcdf..ede171c82ce1 100644
--- a/pkgs/development/python-modules/gmpy/default.nix
+++ b/pkgs/development/python-modules/gmpy/default.nix
@@ -19,6 +19,6 @@ buildPythonPackage rec {
     homepage = "http://www.gmpy.org/";
     description = "gmpy is a C-coded Python extension module that provides fast multiprecision arithmetic to Python";
     platforms = stdenv.lib.platforms.unix;
-    license = stdenv.lib.license.lgpl3;
+    license = stdenv.lib.licenses.lgpl3;
   };
 }
