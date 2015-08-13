From: "Christine Dodrill" <xena@yolo-swag.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nim: 0.11 -> 0.11.2
Date: Thu, 13 Aug 2015 07:34:36 +0000
Message-ID: <9229.patch.01b455dd660a@nixpkgs.nixlore.dev>
In-Reply-To: <9229@nixpkgs.nixlore.dev>
References: <9229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9229/commits/01b455dd660a1abbd23f4915c9769d8fb08d90e8
X-GitHub-Login: Xe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/nim/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/nim/default.nix b/pkgs/development/compilers/nim/default.nix
index 3da27d72814a..6444b7feeb88 100644
--- a/pkgs/development/compilers/nim/default.nix
+++ b/pkgs/development/compilers/nim/default.nix
@@ -1,13 +1,13 @@
 { stdenv, fetchurl, unzip }:
 
 stdenv.mkDerivation rec {
-  name = "nim-0.11.0";
+  name = "nim-0.11.2";
 
   buildInputs = [ unzip ];
 
   src = fetchurl {
     url = "http://nim-lang.org/download/${name}.zip";
-    sha256 = "0l19rrp6nhwhr2z33np4x32c35iba0hhv6w3qwj1sk8bjfpvz4cw";
+    sha256 = "0ay8gkd8fki3d8kbnw2px7rjdlr54kyqh5n1rjhq4vjmqs2wg5s4";
   };
 
   buildPhase   = "sh build.sh";
