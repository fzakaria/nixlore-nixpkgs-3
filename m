From: "Michel Kuhlmann" <michel@kuhlmanns.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] R: 3.2.1 -> 3.2.2
Date: Mon, 17 Aug 2015 08:19:57 +0000
Message-ID: <9291.patch.4c2f778075cf@nixpkgs.nixlore.dev>
In-Reply-To: <9291@nixpkgs.nixlore.dev>
References: <9291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9291/commits/4c2f778075cf7787957f7ab6e98ff8aa0c730ad1
X-GitHub-Login: michelk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/R/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/math/R/default.nix b/pkgs/applications/science/math/R/default.nix
index 0f13faf7513e..ebffc2ad2e4c 100644
--- a/pkgs/applications/science/math/R/default.nix
+++ b/pkgs/applications/science/math/R/default.nix
@@ -6,11 +6,11 @@
 }:
 
 stdenv.mkDerivation rec {
-  name = "R-3.2.1";
+  name = "R-3.2.2";
 
   src = fetchurl {
     url = "http://cran.r-project.org/src/base/R-3/${name}.tar.gz";
-    sha256 = "d59dbc3f04f4604a5cf0fb210b8ea703ef2438b3ee65fd5ab536ec5234f4c982";
+    sha256 = "9c9152e74134b68b0f3a1c7083764adc1cb56fd8336bec003fd0ca550cd2461d";
   };
 
   buildInputs = [ bzip2 gfortran libX11 libXmu libXt
