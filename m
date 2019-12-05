From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] webkitgtk: use python3
Date: Thu, 05 Dec 2019 11:19:22 +0000
Message-ID: <75043.patch.ed3ffa197dd8@nixpkgs.nixlore.dev>
In-Reply-To: <75043@nixpkgs.nixlore.dev>
References: <75043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75043/commits/ed3ffa197dd80c07da61de88ade22f71b786e36f
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/webkitgtk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
index ab1283381eab..30c077f271bb 100644
--- a/pkgs/development/libraries/webkitgtk/default.nix
+++ b/pkgs/development/libraries/webkitgtk/default.nix
@@ -1,7 +1,7 @@
 { stdenv
 , fetchurl
 , perl
-, python2
+, python3
 , ruby
 , bison
 , gperf
@@ -86,7 +86,7 @@ stdenv.mkDerivation rec {
     ninja
     perl
     pkgconfig
-    python2
+    python3
     ruby
   ];
 
