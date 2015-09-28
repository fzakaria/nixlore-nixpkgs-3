From: "David Kleuker" <git@davidak.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio: 0.11.1 -> 0.12.0
Date: Mon, 28 Sep 2015 00:11:12 +0000
Message-ID: <10105.patch.1ec597e03cf4@nixpkgs.nixlore.dev>
In-Reply-To: <10105@nixpkgs.nixlore.dev>
References: <10105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10105/commits/1ec597e03cf4dbfdbd9d280d2874fab4cc9da7a3
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/obs-studio/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
index b231aad07cc5..0ec755a87aa4 100644
--- a/pkgs/applications/video/obs-studio/default.nix
+++ b/pkgs/applications/video/obs-studio/default.nix
@@ -17,11 +17,11 @@ let
   optional = stdenv.lib.optional;
 in stdenv.mkDerivation rec {
   name = "obs-studio-${version}";
-  version = "0.11.1";
+  version = "0.12.0";
 
   src = fetchurl {
     url = "https://github.com/jp9000/obs-studio/archive/${version}.tar.gz";
-    sha256 = "12g1y6y8ixvgvwk75x7qgq0j06d5khd0w3if6kahswlc58q65fm8";
+    sha256 = "0nkfzy9wzsy7y0r02vc0648gx2aa6f7ibahrv89hxqr4x6x8d7di";
   };
 
   buildInputs = [ cmake
@@ -53,3 +53,4 @@ in stdenv.mkDerivation rec {
     license = licenses.gpl2;
   };
 }
+
