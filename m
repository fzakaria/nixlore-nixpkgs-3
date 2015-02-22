From: "Nathaniel Baxter" <nathaniel.baxter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quazip: update from 0.7 to 0.7.1
Date: Sun, 22 Feb 2015 04:24:34 +0000
Message-ID: <6507.patch.e149afe3a1ea@nixpkgs.nixlore.dev>
In-Reply-To: <6507@nixpkgs.nixlore.dev>
References: <6507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6507/commits/e149afe3a1eae95bb776c609e3977fbef39f01a6
X-GitHub-Login: nathanielbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/quazip/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/quazip/default.nix b/pkgs/development/libraries/quazip/default.nix
index 7b1e70e0eed3..4db9d8b4665f 100644
--- a/pkgs/development/libraries/quazip/default.nix
+++ b/pkgs/development/libraries/quazip/default.nix
@@ -1,11 +1,11 @@
 { fetchurl, stdenv, zip, zlib, qt }:
 
 stdenv.mkDerivation rec {
-  name = "quazip-0.7";
+  name = "quazip-0.7.1";
 
   src = fetchurl {
     url = "mirror://sourceforge/quazip/${name}.tar.gz";
-    sha256 = "8af5e7f9bff98b5a2982800a292eae0176c2b41a98a8deab14f4e1cbe07674a4";
+    sha256 = "1pijy6zn8kdx9m6wrckid24vkgp250hklbpmgrpixiam6l889jbq";
   };
 
   configurePhase = "cd quazip && qmake quazip.pro";
