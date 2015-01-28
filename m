From: "Ambroz Bizjak" <ambrop7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bison: Update to 3.0.4.
Date: Wed, 28 Jan 2015 21:28:25 +0000
Message-ID: <6035.patch.6e8df810bbe8@nixpkgs.nixlore.dev>
In-Reply-To: <6035@nixpkgs.nixlore.dev>
References: <6035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6035/commits/6e8df810bbe8e9fa7c024dea689792552c2a4343
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/parsing/bison/3.x.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/parsing/bison/3.x.nix b/pkgs/development/tools/parsing/bison/3.x.nix
index 49602a232010..b38751ba99e4 100644
--- a/pkgs/development/tools/parsing/bison/3.x.nix
+++ b/pkgs/development/tools/parsing/bison/3.x.nix
@@ -1,11 +1,11 @@
 { stdenv, fetchurl, m4, perl }:
 
 stdenv.mkDerivation rec {
-  name = "bison-3.0.2";
+  name = "bison-3.0.4";
 
   src = fetchurl {
     url = "mirror://gnu/bison/${name}.tar.gz";
-    sha256 = "1vc17y6242jlwp0gdj7wsim3nvc1ws7q3j0v3065nz8g9hd9vwnd";
+    sha256 = "b67fd2daae7a64b5ba862c66c07c1addb9e6b1b05c5f2049392cfd8a2172952e";
   };
 
   nativeBuildInputs = [ m4 perl ];
