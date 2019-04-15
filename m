From: "justinwoo" <moomoowoo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] purescript: 0.12.4 -> 0.12.5
Date: Mon, 15 Apr 2019 10:01:28 +0000
Message-ID: <59589.patch.c6ff3ec24f12@nixpkgs.nixlore.dev>
In-Reply-To: <59589@nixpkgs.nixlore.dev>
References: <59589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59589/commits/c6ff3ec24f1247967e2d111145e1e4a77001f1c8
X-GitHub-Login: justinwoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/purescript/purescript/releases/v0.12.5
---
 .../compilers/purescript/purescript/default.nix        | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/purescript/purescript/default.nix b/pkgs/development/compilers/purescript/purescript/default.nix
index 0bfb8de0061b..65755bdc01c9 100644
--- a/pkgs/development/compilers/purescript/purescript/default.nix
+++ b/pkgs/development/compilers/purescript/purescript/default.nix
@@ -18,19 +18,19 @@ let
 
 in stdenv.mkDerivation rec {
   name = "purs-simple";
-  version = "v0.12.4";
+  version = "v0.12.5";
 
   src =
     if stdenv.isDarwin
     then
     fetchurl {
-      url = "https://github.com/purescript/purescript/releases/download/v0.12.4/macos.tar.gz";
-      sha256 = "046b18plakwvqr77x1hybhfiyzrhnnq0q5ixcmypri1mkkdsmczx";
+      url = "https://github.com/purescript/purescript/releases/download/v0.12.5/macos.tar.gz";
+      sha256 = "15j9lkrl15dicx37bmh0199b3qdixig7w24wvdzi20jqbacz8nkn";
     }
     else
     fetchurl {
-      url = "https://github.com/purescript/purescript/releases/download/v0.12.4/linux64.tar.gz";
-      sha256 = "18yny533sjfgacxqx1ki306nhznj4q6nv52c83l82gqj8amyj7k0";
+      url = "https://github.com/purescript/purescript/releases/download/v0.12.5/linux64.tar.gz";
+      sha256 = "07dva5gxq77g787krscv4dsz5088fzkvpmm9fwxw9a59jszzs7kq";
     };
 
 
