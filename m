From: "Micxjo Funkcio" <micxjo@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnuplot: 5.0.0 -> 5.0.3
Date: Fri, 22 Apr 2016 03:35:40 +0000
Message-ID: <14884.patch.390abc547b70@nixpkgs.nixlore.dev>
In-Reply-To: <14884@nixpkgs.nixlore.dev>
References: <14884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14884/commits/390abc547b709eceb333d80d4478baf091c4303d
X-GitHub-Login: micxjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/gnuplot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/graphics/gnuplot/default.nix b/pkgs/tools/graphics/gnuplot/default.nix
index 2b78f1fba405..5c70d0e7d0ae 100644
--- a/pkgs/tools/graphics/gnuplot/default.nix
+++ b/pkgs/tools/graphics/gnuplot/default.nix
@@ -21,11 +21,11 @@ let
   withX = libX11 != null && !aquaterm && !stdenv.isDarwin;
 in
 stdenv.mkDerivation rec {
-  name = "gnuplot-5.0.0";
+  name = "gnuplot-5.0.3";
 
   src = fetchurl {
     url = "mirror://sourceforge/gnuplot/${name}.tar.gz";
-    sha256 = "1bqg6zbsin9w9m53rbf6adzv0j2gs66z2p5pkd060jlipk2lnza1";
+    sha256 = "05f7p21d2b0r3h0af8i75bh2inx9pws1k4crx5c400927xgy6vjz";
   };
 
   buildInputs =
