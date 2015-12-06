From: "goodwillcoding" <goodwillcoding@webhippo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add gobjectIntrospection to the scope
Date: Sun, 06 Dec 2015 18:56:21 +0000
Message-ID: <11511.patch.41f594a29981@nixpkgs.nixlore.dev>
In-Reply-To: <11511@nixpkgs.nixlore.dev>
References: <11511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11511/commits/41f594a29981ca03fc5843e373ee80cfd296583c
X-GitHub-Login: goodwillcoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libgtop/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libgtop/default.nix b/pkgs/development/libraries/libgtop/default.nix
index 30f3802686eb..e430dc967f89 100644
--- a/pkgs/development/libraries/libgtop/default.nix
+++ b/pkgs/development/libraries/libgtop/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, glib, pkgconfig, perl, intltool }:
+{ stdenv, fetchurl, glib, pkgconfig, perl, intltool, gobjectIntrospection }:
 stdenv.mkDerivation {
   name = "libgtop-2.32.0";
 
