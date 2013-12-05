From: "Roelof Wobben" <rwobben@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] update patch for cogl to 1.9.6
Date: Thu, 05 Dec 2013 16:37:46 +0000
Message-ID: <1334.patch.5a94ef5a7359@nixpkgs.nixlore.dev>
In-Reply-To: <1334@nixpkgs.nixlore.dev>
References: <1334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1334/commits/5a94ef5a73599c3295df99bf8bca101dcb29fd13
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/cogl/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/cogl/default.nix b/pkgs/development/libraries/cogl/default.nix
index abb92f7b08b4..c1c57a60dc82 100644
--- a/pkgs/development/libraries/cogl/default.nix
+++ b/pkgs/development/libraries/cogl/default.nix
@@ -3,11 +3,11 @@
 , pangoSupport ? true, pango, cairo }:
 
 stdenv.mkDerivation rec {
-  name = "cogl-1.8.2";
+  name = "cogl-1.9.6";
 
   src = fetchurl {
-    url = mirror://gnome/sources/cogl/1.8/cogl-1.8.2.tar.xz;
-    sha256 = "1ix87hz3qxqysqwx58wbc46lzchlmfs08fjzbf3l6mmsqj8gs9pc";
+    url = mirror://gnome/sources/cogl/1.9/cogl-1.9.6.tar.xz;
+    sha256 = "0pq9ah8yqyradinrgcfihw4cb06k1a5p7al9na4rrx63vgmin8s3";
   };
 
   nativeBuildInputs = [ pkgconfig ];
