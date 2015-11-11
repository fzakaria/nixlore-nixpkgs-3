From: "Desmond O. Chang" <dochang@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gradle: 2.6 -> 2.8
Date: Wed, 11 Nov 2015 08:48:24 +0000
Message-ID: <10960.patch.b9c11de2a8f0@nixpkgs.nixlore.dev>
In-Reply-To: <10960@nixpkgs.nixlore.dev>
References: <10960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10960/commits/b9c11de2a8f031e606c0054a01b4a57dc44d73ad
X-GitHub-Login: dochang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/gradle/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
index 185f4a29e00d..ca8c57170670 100644
--- a/pkgs/development/tools/build-managers/gradle/default.nix
+++ b/pkgs/development/tools/build-managers/gradle/default.nix
@@ -1,11 +1,11 @@
 { stdenv, fetchurl, unzip, jdk, makeWrapper }:
 
 stdenv.mkDerivation rec {
-  name = "gradle-2.6";
+  name = "gradle-2.8";
 
   src = fetchurl {
     url = "http://services.gradle.org/distributions/${name}-bin.zip";
-    sha256 = "10ww9vqyi5jkdw5bna14y63fjfhh40n81q7qsfhdycgj19b8ra8q";
+    sha256 = "1jq3m6ihvcxyp37mwsg3i8li9hd6rpv8ri8ih2mgvph4y71bk3d8";
   };
 
   installPhase = ''
