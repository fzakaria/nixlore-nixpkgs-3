From: "Yann Hodique" <yann.hodique@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zile: 2.4.13 -> 2.4.14
Date: Sat, 07 Oct 2017 23:15:24 +0000
Message-ID: <30209.patch.8de8cf79d37b@nixpkgs.nixlore.dev>
In-Reply-To: <30209@nixpkgs.nixlore.dev>
References: <30209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30209/commits/8de8cf79d37b9ec8cd745ec95d17559ddead271f
X-GitHub-Login: sigma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/zile/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/zile/default.nix b/pkgs/applications/editors/zile/default.nix
index fc2e8aa03de3..24eab99ab278 100644
--- a/pkgs/applications/editors/zile/default.nix
+++ b/pkgs/applications/editors/zile/default.nix
@@ -1,11 +1,11 @@
 { fetchurl, stdenv, pkgconfig, ncurses, boehmgc, perl, help2man }:
 
 stdenv.mkDerivation rec {
-  name = "zile-2.4.13";
+  name = "zile-2.4.14";
 
   src = fetchurl {
     url = "mirror://gnu/zile/${name}.tar.gz";
-    sha256 = "03mcg0bxkzprlsx8y6h22w924pzx4a9zr7zm3g11j8j3x9lz75f7";
+    sha256 = "0x3byaddms8l3g7igx6njycqsq98wgapysdb5c7lhcnajlkp8y3s";
   };
 
   buildInputs = [ pkgconfig ncurses boehmgc ];
