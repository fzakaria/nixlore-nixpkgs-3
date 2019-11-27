From: "Sorin Iclanzan" <sorin@iclanzan.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libterm-neovim: 2019-08-28 -> 2019-10-08
Date: Wed, 27 Nov 2019 20:47:37 +0000
Message-ID: <74365.patch.4040b6e573dd@nixpkgs.nixlore.dev>
In-Reply-To: <74365@nixpkgs.nixlore.dev>
References: <74365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74365/commits/4040b6e573dd8a842beabae45c26623d5eb6a0e5
X-GitHub-Login: iclanzan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating to the same version as neovim ships with fixes
https://github.com/NixOS/nixpkgs/issues/74286.
---
 pkgs/development/libraries/libvterm-neovim/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/libvterm-neovim/default.nix b/pkgs/development/libraries/libvterm-neovim/default.nix
index 231b426e6a7d..50ee7e4d3873 100644
--- a/pkgs/development/libraries/libvterm-neovim/default.nix
+++ b/pkgs/development/libraries/libvterm-neovim/default.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation {
   pname = "libvterm-neovim";
-  version = "2019-08-28";
+  version = "2019-10-08";
 
   src = fetchFromGitHub {
     owner = "neovim";
     repo = "libvterm";
-    rev = "1aa95e24d8f07a396aa80b7cd52f93e2b5bcca79";
-    sha256 = "0vjd397lqrfv4kc79i5izva4bynbymx3gllkg281fnk0b15vxfif";
+    rev = "7c72294d84ce20da4c27362dbd7fa4b08cfc91da";
+    sha256 = "111qyxq33x74dwdnqcnzlv9j0n8hxyribd6ppwcsxmyrniyw9qrk";
   };
 
   buildInputs = [ perl ];
