From: "Mohammed Yaseen Mowzer" <yaseen@mowzer.co.za>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] geogebra: 5.0.254.0 -> 5.0.265.0
Date: Sun, 31 Jul 2016 12:40:48 +0000
Message-ID: <17400.patch.8364e342f591@nixpkgs.nixlore.dev>
In-Reply-To: <17400@nixpkgs.nixlore.dev>
References: <17400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17400/commits/8364e342f591052864bf1b693eb8abbf0ec344b2
X-GitHub-Login: moyamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/geogebra/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/math/geogebra/default.nix b/pkgs/applications/science/math/geogebra/default.nix
index 0b5f776126d3..799e87d7a33c 100644
--- a/pkgs/applications/science/math/geogebra/default.nix
+++ b/pkgs/applications/science/math/geogebra/default.nix
@@ -1,7 +1,7 @@
 {stdenv, fetchurl, jre}:
 
 let
-  version = "5.0.264.0";
+  version = "5.0.265.0";
 in
   stdenv.mkDerivation {
     name = "geogebra-${version}";
@@ -9,7 +9,7 @@ in
 
     src = fetchurl {
       url = "http://download.geogebra.org/installers/5.0/GeoGebra-Linux-Portable-${version}.tar.bz2";
-      sha256 = "da96e1c9a10fd066a1814937993809a8c964f6f2ca1660246f823eb0afe5ee52";
+      sha256 = "74e5abfa098ee0fc464cd391cd3ef6db474ff25e8ea4fbcd82c4b4b5d3d5c459";
     };
 
     installPhase = ''
