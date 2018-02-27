From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iasl: 20170303 -> 20180209
Date: Tue, 27 Feb 2018 03:26:47 +0000
Message-ID: <35723.patch.1c456ad01c19@nixpkgs.nixlore.dev>
In-Reply-To: <35723@nixpkgs.nixlore.dev>
References: <35723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35723/commits/1c456ad01c19c284029e2191bb6081fd0d2c419d
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Semi-automatic update. These checks were performed:

- built on NixOS
- ran `/nix/store/d7l4a4lgz30by8vrnzj9a7g33vjjf620-iasl-20180209/bin/iasl -h` got 0 exit code
- ran `/nix/store/d7l4a4lgz30by8vrnzj9a7g33vjjf620-iasl-20180209/bin/iasl -v` and found version 20180209
- ran `/nix/store/d7l4a4lgz30by8vrnzj9a7g33vjjf620-iasl-20180209/bin/iasl -h` and found version 20180209
- found 20180209 in filename of file in /nix/store/d7l4a4lgz30by8vrnzj9a7g33vjjf620-iasl-20180209
---
 pkgs/development/compilers/iasl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/iasl/default.nix b/pkgs/development/compilers/iasl/default.nix
index 5e0970ea12f4..6e847dd91f75 100644
--- a/pkgs/development/compilers/iasl/default.nix
+++ b/pkgs/development/compilers/iasl/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   name = "iasl-${version}";
-  version = "20170303";
+  version = "20180209";
 
   src = fetchurl {
     url = "https://acpica.org/sites/acpica/files/acpica-unix-${version}.tar.gz";
-    sha256 = "1dc933rr11gv1nlaf5j8ih1chdakbjbjkn34jgbm330zppmck4y0";
+    sha256 = "1rpdfwa4vwnvyxdp9ygqjckmabc3s8kyg3jyq4n4f0rhr1zl4zy5";
   };
 
   NIX_CFLAGS_COMPILE = "-O3";
