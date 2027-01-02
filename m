From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freeipmi: 1.6.20 -> 1.7.1
Date: Sat, 02 Jan 2027 13:04:58 +0000
Message-ID: <610542.patch.c96acd9c2402@nixpkgs.nixlore.dev>
In-Reply-To: <610542@nixpkgs.nixlore.dev>
References: <610542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610542/commits/c96acd9c2402f4492e56060cb2519478a0556c0e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freeipmi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/freeipmi/package.nix b/pkgs/by-name/fr/freeipmi/package.nix
index 92452b474634..2525585595b8 100644
--- a/pkgs/by-name/fr/freeipmi/package.nix
+++ b/pkgs/by-name/fr/freeipmi/package.nix
@@ -12,12 +12,12 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "1.6.20";
+  version = "1.7.1";
   pname = "freeipmi";
 
   src = fetchurl {
     url = "mirror://gnu/freeipmi/freeipmi-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-nMZEUw7mKf+5TW/SCefLSouK5md/idLcRh7+2bLnCfI=";
+    sha256 = "sha256-Y42gsvLA9DMuLke8+1ZiYJtaGh5ZiRiR6Qb+3tBcRTU=";
   };
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
