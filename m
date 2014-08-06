From: "Jascha Geerds" <jg@ekby.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update libnm-qt to 0.9.8.2
Date: Wed, 06 Aug 2014 08:44:10 +0000
Message-ID: <3477.patch.b839152e8e1d@nixpkgs.nixlore.dev>
In-Reply-To: <3477@nixpkgs.nixlore.dev>
References: <3477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3477/commits/b839152e8e1d63783b79dd470ba2eb37cd2e8101
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libnm-qt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libnm-qt/default.nix b/pkgs/development/libraries/libnm-qt/default.nix
index 44c8b406e459..6e8545a3ba07 100644
--- a/pkgs/development/libraries/libnm-qt/default.nix
+++ b/pkgs/development/libraries/libnm-qt/default.nix
@@ -2,7 +2,7 @@
 
 let
   pname = "libnm-qt";
-  version = "0.9.8.1";
+  version = "0.9.8.2";
   name = "${pname}-${version}";
 in
 stdenv.mkDerivation {
@@ -19,7 +19,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "mirror://kde/unstable/networkmanager-qt/${version}/src/${name}.tar.xz";
-    sha256 = "cde8bed2beb57015cb5f6772c1fe0843aab299b9529578c5406ba7fe614af23d";
+    sha256 = "118fa4732536677f889b2776ec45bd0c726f26abcb8e8b6f8dfcaee265475f33";
   };
 
   meta = with stdenv.lib; {
