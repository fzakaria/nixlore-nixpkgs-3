From: "Tristan Carel" <tristan.carel@epfl.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] numpy: 1.13.3 -> 1.14.0
Date: Mon, 05 Feb 2018 09:34:29 +0000
Message-ID: <34614.patch.fafd3687f6ca@nixpkgs.nixlore.dev>
In-Reply-To: <34614@nixpkgs.nixlore.dev>
References: <34614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34614/commits/fafd3687f6ca0f922352f5d017b9db0d72046428
X-GitHub-Login: tristan0x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/numpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/numpy/default.nix b/pkgs/development/python-modules/numpy/default.nix
index 2d575d8742aa..d96ab5856582 100644
--- a/pkgs/development/python-modules/numpy/default.nix
+++ b/pkgs/development/python-modules/numpy/default.nix
@@ -2,13 +2,13 @@
 
 buildPythonPackage rec {
   pname = "numpy";
-  version = "1.13.3";
+  version = "1.14.0";
   name = "${pname}-${version}";
 
   src = fetchPypi {
     inherit pname version;
     extension = "zip";
-    sha256 = "36ee86d5adbabc4fa2643a073f93d5504bdfed37a149a3a49f4dde259f35a750";
+    sha256 = "1ywrq31sy8hkgis1sv9kgac53v2478r1i01442s0f8r1bf9l7rix";
   };
 
   disabled = isPyPy;
