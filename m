From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/20] taglib: 1.10 -> 1.11
Date: Tue, 31 May 2016 10:52:43 +0000
Message-ID: <15856.patch.bbca871ad07e@nixpkgs.nixlore.dev>
In-Reply-To: <15856@nixpkgs.nixlore.dev>
References: <15856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15856/commits/bbca871ad07ec67db43fdf52c8ec00ac5275ac1e
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/taglib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/taglib/default.nix b/pkgs/development/libraries/taglib/default.nix
index 0937b2fe8cfe..e5f9d5e42a30 100644
--- a/pkgs/development/libraries/taglib/default.nix
+++ b/pkgs/development/libraries/taglib/default.nix
@@ -1,11 +1,11 @@
 {stdenv, fetchurl, zlib, cmake}:
 
 stdenv.mkDerivation rec {
-  name = "taglib-1.10";
+  name = "taglib-1.11";
 
   src = fetchurl {
     url = "http://taglib.github.io/releases/${name}.tar.gz";
-    sha256 = "1alv6vp72p0x9i9yscmz2a71anjwqy53y9pbcbqxvc1c0i82vhr4";
+    sha256 = "1272xj07ky86prnm8qzw8izk9i2ln3172032n8q9mzvhv6rsnk7d";
   };
 
   cmakeFlags = "-DWITH_ASF=ON -DWITH_MP4=ON";
