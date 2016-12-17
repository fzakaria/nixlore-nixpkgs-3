From: "Alexandre Peyroux" <alex@px.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liborc: 0.4.16 -> 0.4.26
Date: Sat, 17 Dec 2016 15:36:38 +0000
Message-ID: <21238.patch.916186a7aea1@nixpkgs.nixlore.dev>
In-Reply-To: <21238@nixpkgs.nixlore.dev>
References: <21238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21238/commits/916186a7aea11408687d08207be331a6f292feb6
X-GitHub-Login: apeyroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/liborc/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/liborc/default.nix b/pkgs/development/libraries/liborc/default.nix
index 2b298c97379c..b24a4a4b016e 100644
--- a/pkgs/development/libraries/liborc/default.nix
+++ b/pkgs/development/libraries/liborc/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   name = "liborc-${version}";
-  version = "0.4.16";
+  version = "0.4.26";
 
   src = fetchurl {
-    url = "http://http.debian.net/debian/pool/main/o/orc/orc_${version}.orig.tar.gz";
-    sha256 = "1asq58gm87ig60ib4cs69hyqhnsirqkdlidnchhx83halbdlw3kh";
+    url = "http://http.debian.net/debian/pool/main/o/orc/orc_${version}.orig.tar.xz";
+    sha256 = "0jd69ynvr3k70mlxxgbsk047l1rd63m1wkj3qdcq7644xy0gllkx";
   };
 
   meta = with stdenv.lib; {
