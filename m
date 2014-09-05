From: "Robert M. Mather" <robert.mather.rmm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] Ur/Web compiler: new release, 20140531 -> 20140615
Date: Fri, 05 Sep 2014 09:43:55 +0000
Message-ID: <3976.patch.49ac68b187dc@nixpkgs.nixlore.dev>
In-Reply-To: <3976@nixpkgs.nixlore.dev>
References: <3976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3976/commits/49ac68b187dc93692d641a4e1792008865978d3e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/urweb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/urweb/default.nix b/pkgs/development/compilers/urweb/default.nix
index bd457b227e6f..5b6b090d49c8 100644
--- a/pkgs/development/compilers/urweb/default.nix
+++ b/pkgs/development/compilers/urweb/default.nix
@@ -2,12 +2,12 @@
 
 stdenv.mkDerivation rec {
   pname = "urweb";
-  version = "20140531";
+  version = "20140615";
   name = "${pname}-${version}";
 
   src = fetchurl {
     url = "http://www.impredicative.com/ur/${name}.tgz";
-    sha256 = "0gbk16hzs8267cfhb7w1cqgjxdv2icxg5clxdbda6qsn84jaf3n4";
+    sha256 = "0rh7v047na16j4myik72700am4g9530ghpj83lxgrv98q7f5qcl1";
   };
 
   buildInputs = [ stdenv.gcc file openssl mlton mysql postgresql sqlite ];
