From: "AesaKamar" <aesa.kamar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] openjdk8: 1.8.0_121-8.20.0.5 -> 1.8.0_202-8.36.0.1
Date: Fri, 05 Apr 2019 02:46:11 +0000
Message-ID: <58990.patch.0e10ca396146@nixpkgs.nixlore.dev>
In-Reply-To: <58990@nixpkgs.nixlore.dev>
References: <58990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58990/commits/0e10ca396146f6f43aff53f232ddf10379c7a0bd
X-GitHub-Login: AesaKamar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/openjdk/darwin/8.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/openjdk/darwin/8.nix b/pkgs/development/compilers/openjdk/darwin/8.nix
index 7457ffceab1f..c5c9f1991e6f 100644
--- a/pkgs/development/compilers/openjdk/darwin/8.nix
+++ b/pkgs/development/compilers/openjdk/darwin/8.nix
@@ -7,11 +7,11 @@ let
   };
 
   jdk = stdenv.mkDerivation {
-    name = "zulu1.8.0_121-8.20.0.5";
+    name = "zulu1.8.0_202-8.36.0.1";
 
     src = fetchurl {
-      url = "http://cdn.azul.com/zulu/bin/zulu8.20.0.5-jdk8.0.121-macosx_x64.zip";
-      sha256 = "2a58bd1d9b0cbf0b3d8d1bcdd117c407e3d5a0ec01e2f53565c9bec5cf9ea78b";
+      url = "http://cdn.azul.com/zulu/bin/zulu8.36.0.1-ca-jdk8.0.202-macosx_x64.zip";
+      sha256 = "37556902100779fc2a1aab88015fb59de383a75054e7dd50975b004779a02269";
       curlOpts = "-H Referer:https://www.azul.com/downloads/zulu/zulu-linux/";
     };
 
