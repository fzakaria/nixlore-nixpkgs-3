From: "Song Wenwu" <iyzsong@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vala: fix typo in license
Date: Tue, 07 Jan 2014 09:41:48 +0000
Message-ID: <1470.patch.7a61edec6b16@nixpkgs.nixlore.dev>
In-Reply-To: <1470@nixpkgs.nixlore.dev>
References: <1470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1470/commits/7a61edec6b166ef75166a05a46bb763c312bd3fc
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/vala/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/vala/default.nix b/pkgs/development/compilers/vala/default.nix
index ae0692801437..95c37edb09a2 100644
--- a/pkgs/development/compilers/vala/default.nix
+++ b/pkgs/development/compilers/vala/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Compiler for GObject type system";
     homepage = "http://live.gnome.org/Vala";
-    license = stdenv.lib.licenses.gpl21Plus;
+    license = stdenv.lib.licenses.lgpl21Plus;
     platforms = stdenv.lib.platforms.unix;
     maintainers = with stdenv.lib.maintainers; [ antono iyzsong ];
   };
