From: "Michael Fellinger" <m.fellinger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] di: 4.35 -> 4.36
Date: Sun, 01 Nov 2015 11:56:46 +0000
Message-ID: <10776.patch.ccd16c338d13@nixpkgs.nixlore.dev>
In-Reply-To: <10776@nixpkgs.nixlore.dev>
References: <10776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10776/commits/ccd16c338d1339e70322809ef56938f57405c6a3
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/di/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/system/di/default.nix b/pkgs/tools/system/di/default.nix
index dc15ce13bccb..9dec905379be 100644
--- a/pkgs/tools/system/di/default.nix
+++ b/pkgs/tools/system/di/default.nix
@@ -1,11 +1,11 @@
 { stdenv, fetchurl }:
 
 stdenv.mkDerivation rec {
-  name = "di-4.35";
+  name = "di-4.36";
 
   src = fetchurl {
     url = "http://gentoo.com/di/${name}.tar.gz";
-    sha256 = "1lkiggvdm6wi14xy8845w6mqqr50j2q7g0i2rdcs7qw5gb7gmprc";
+    sha256 = "11kd9jawpkir6qwjciis9l5fdvgbp9yndcv4rg6k3x9x1and40zb";
   };
 
   makeFlags = "INSTALL_DIR=$(out)";
