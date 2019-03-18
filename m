From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cherry: 1.2 -> 1.3
Date: Mon, 18 Mar 2019 03:04:56 +0000
Message-ID: <57841.patch.34b255f2f38f@nixpkgs.nixlore.dev>
In-Reply-To: <57841@nixpkgs.nixlore.dev>
References: <57841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57841/commits/34b255f2f38fd6180196cb0d74a6427d8d2ccbac
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/turquoise-hexagon/cherry/releases/tag/1.3
---
 pkgs/data/fonts/cherry/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/data/fonts/cherry/default.nix b/pkgs/data/fonts/cherry/default.nix
index c798c7a8ac0c..6d1c4b10c91a 100644
--- a/pkgs/data/fonts/cherry/default.nix
+++ b/pkgs/data/fonts/cherry/default.nix
@@ -1,15 +1,14 @@
 { stdenv, fetchFromGitHub, bdftopcf }:
 
 stdenv.mkDerivation rec {
-  name = "${pname}-${version}";
   pname = "cherry";
-  version = "1.2";
+  version = "1.3";
 
   src = fetchFromGitHub {
     owner = "turquoise-hexagon";
     repo = pname;
     rev = version;
-    sha256 = "1sfajzndv78v8hb156876i2rw3zw8xys6qi8zr4yi0isgsqj5yx5";
+    sha256 = "1zaiqspf6y0hpszhihdsvsyw33d3ffdap4dym7w45wfrhdpvpi0p";
   };
 
   nativeBuildInputs = [ bdftopcf ];
