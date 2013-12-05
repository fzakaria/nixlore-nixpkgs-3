From: "Roelof Wobben" <rwobben@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] removed wrong patch
Date: Thu, 05 Dec 2013 19:03:35 +0000
Message-ID: <1335.patch.583390c6bb62@nixpkgs.nixlore.dev>
In-Reply-To: <1335@nixpkgs.nixlore.dev>
References: <1335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1335/commits/583390c6bb62938b357cb71394b9c8d75504955b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 cogl_update.patch | 18 ------------------
 1 file changed, 18 deletions(-)
 delete mode 100644 cogl_update.patch

diff --git a/cogl_update.patch b/cogl_update.patch
deleted file mode 100644
index fcb626f791f5..000000000000
--- a/cogl_update.patch
+++ /dev/null
@@ -1,18 +0,0 @@
-diff --git a/pkgs/development/libraries/cogl/default.nix b/pkgs/development/libraries/cogl/default.nix
-index abb92f7..c1c57a6 100644
---- a/pkgs/development/libraries/cogl/default.nix
-+++ b/pkgs/development/libraries/cogl/default.nix
-@@ -3,11 +3,11 @@
- , pangoSupport ? true, pango, cairo }:
- 
- stdenv.mkDerivation rec {
--  name = "cogl-1.8.2";
-+  name = "cogl-1.9.6";
- 
-   src = fetchurl {
--    url = mirror://gnome/sources/cogl/1.8/cogl-1.8.2.tar.xz;
--    sha256 = "1ix87hz3qxqysqwx58wbc46lzchlmfs08fjzbf3l6mmsqj8gs9pc";
-+    url = mirror://gnome/sources/cogl/1.9/cogl-1.9.6.tar.xz;
-+    sha256 = "0pq9ah8yqyradinrgcfihw4cb06k1a5p7al9na4rrx63vgmin8s3";
-   };
- 
