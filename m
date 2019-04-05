From: "AesaKamar" <aesa.kamar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] name
Date: Fri, 05 Apr 2019 02:46:14 +0000
Message-ID: <58990.patch.f9d1ceee22a9@nixpkgs.nixlore.dev>
In-Reply-To: <58990@nixpkgs.nixlore.dev>
References: <58990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58990/commits/f9d1ceee22a9392723b6b984243b0e5eb1bd6ce9
X-GitHub-Login: AesaKamar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/openjdk/darwin/8.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/openjdk/darwin/8.nix b/pkgs/development/compilers/openjdk/darwin/8.nix
index 3f366b19315a..f1cb28db89a7 100644
--- a/pkgs/development/compilers/openjdk/darwin/8.nix
+++ b/pkgs/development/compilers/openjdk/darwin/8.nix
@@ -6,9 +6,8 @@ let
     sha256 = "0nk7m0lgcbsvldq2wbfni2pzq8h818523z912i7v8hdcij5s48c0";
   };
 
-  update = "202";
   jdk = stdenv.mkDerivation {
-    name = "openjdk-zulu-8u${update}";
+    name = "zulu8.36.0.1-ca-jdk8.0.202";
 
     src = fetchurl {
       url = "http://cdn.azul.com/zulu/bin/zulu8.36.0.1-ca-jdk8.0.202-macosx_x64.zip";
