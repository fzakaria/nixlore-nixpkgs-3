From: "Robert M. Mather" <robert.mather.rmm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Ur/Web compiler: new release, 20140531 -> 20140830
Date: Fri, 05 Sep 2014 09:43:59 +0000
Message-ID: <3976.patch.cdc2834feade@nixpkgs.nixlore.dev>
In-Reply-To: <3976@nixpkgs.nixlore.dev>
References: <3976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3976/commits/cdc2834feadece8850b474dacdf6d90a1b1a3a8c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/urweb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/urweb/default.nix b/pkgs/development/compilers/urweb/default.nix
index 5b6b090d49c8..e8b8991849a9 100644
--- a/pkgs/development/compilers/urweb/default.nix
+++ b/pkgs/development/compilers/urweb/default.nix
@@ -2,12 +2,12 @@
 
 stdenv.mkDerivation rec {
   pname = "urweb";
-  version = "20140615";
+  version = "20140830";
   name = "${pname}-${version}";
 
   src = fetchurl {
     url = "http://www.impredicative.com/ur/${name}.tgz";
-    sha256 = "0rh7v047na16j4myik72700am4g9530ghpj83lxgrv98q7f5qcl1";
+   sha256 = "0l4zhvdy2fdvhihyl4gl09v8q4w05b1k0c6h4k8281px96d5ljgr";
   };
 
   buildInputs = [ stdenv.gcc file openssl mlton mysql postgresql sqlite ];
