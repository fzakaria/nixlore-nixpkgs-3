From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libphonenumber: 8.9.9 -> 8.10.17
Date: Wed, 04 Sep 2019 00:48:49 +0000
Message-ID: <68067.patch.47d09273bd72@nixpkgs.nixlore.dev>
In-Reply-To: <68067@nixpkgs.nixlore.dev>
References: <68067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68067/commits/47d09273bd724e23df0ad2907476c141b4588458
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libphonenumber/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libphonenumber/default.nix b/pkgs/development/libraries/libphonenumber/default.nix
index 4cb327ff527b..827153761774 100644
--- a/pkgs/development/libraries/libphonenumber/default.nix
+++ b/pkgs/development/libraries/libphonenumber/default.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchFromGitHub, cmake, gmock, boost, pkgconfig, protobuf, icu }:
 
 let
-  version = "8.9.9";
+  version = "8.10.17";
 in
 stdenv.mkDerivation {
   name = "phonenumber-${version}";
@@ -11,7 +11,7 @@ stdenv.mkDerivation {
     owner = "googlei18n";
     repo = "libphonenumber";
     rev = "v${version}";
-    sha256 = "005visnfnr84blgdi0yp4hrzskwbsnawrzv6lqfi9f073l6w5j6w";
+    sha256 = "0h2zkcymzbfpirccgij3dm9jzagsqzsz2mq1j13cykcxa0n8a5fb";
   };
 
   nativeBuildInputs = [
