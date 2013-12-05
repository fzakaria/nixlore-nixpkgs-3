From: "Roelof Wobben" <rwobben@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] updated cogl
Date: Thu, 05 Dec 2013 19:03:34 +0000
Message-ID: <1335.patch.601f9693f207@nixpkgs.nixlore.dev>
In-Reply-To: <1335@nixpkgs.nixlore.dev>
References: <1335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1335/commits/601f9693f207516c5d70b832917e718bc1e7f0ff
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/cogl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/cogl/default.nix b/pkgs/development/libraries/cogl/default.nix
index abb92f7b08b4..581977d410d8 100644
--- a/pkgs/development/libraries/cogl/default.nix
+++ b/pkgs/development/libraries/cogl/default.nix
@@ -3,10 +3,10 @@
 , pangoSupport ? true, pango, cairo }:
 
 stdenv.mkDerivation rec {
-  name = "cogl-1.8.2";
+  name = "cogl-1.9.6";
 
   src = fetchurl {
-    url = mirror://gnome/sources/cogl/1.8/cogl-1.8.2.tar.xz;
+    url = mirror://gnome/sources/cogl/1.9/cogl-1.9.6.tar.xz;
     sha256 = "1ix87hz3qxqysqwx58wbc46lzchlmfs08fjzbf3l6mmsqj8gs9pc";
   };
 
