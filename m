From: "justinwoo" <moomoowoo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] purescript: upgrade to 0.12.4
Date: Mon, 08 Apr 2019 07:38:38 +0000
Message-ID: <59147.patch.9b0175c9682c@nixpkgs.nixlore.dev>
In-Reply-To: <59147@nixpkgs.nixlore.dev>
References: <59147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59147/commits/9b0175c9682c5b581f465d7a9836831937fbba7d
X-GitHub-Login: justinwoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/purescript/purescript/default.nix        | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/purescript/purescript/default.nix b/pkgs/development/compilers/purescript/purescript/default.nix
index 5e84f2d874a5..0bfb8de0061b 100644
--- a/pkgs/development/compilers/purescript/purescript/default.nix
+++ b/pkgs/development/compilers/purescript/purescript/default.nix
@@ -18,19 +18,19 @@ let
 
 in stdenv.mkDerivation rec {
   name = "purs-simple";
-  version = "v0.12.3";
+  version = "v0.12.4";
 
   src =
     if stdenv.isDarwin
     then
     fetchurl {
-      url = "https://github.com/purescript/purescript/releases/download/v0.12.3/macos.tar.gz";
-      sha256 = "1f916gv4fz571l4jvr15xjnsvjyy4nljv2ii9njwlm7k6yr5m0qn";
+      url = "https://github.com/purescript/purescript/releases/download/v0.12.4/macos.tar.gz";
+      sha256 = "046b18plakwvqr77x1hybhfiyzrhnnq0q5ixcmypri1mkkdsmczx";
     }
     else
     fetchurl {
-      url = "https://github.com/purescript/purescript/releases/download/v0.12.3/linux64.tar.gz";
-      sha256 = "1fad862a2sv4njxbbcfzibbi585m6is3ywb94nmjl8ax254baj3i";
+      url = "https://github.com/purescript/purescript/releases/download/v0.12.4/linux64.tar.gz";
+      sha256 = "18yny533sjfgacxqx1ki306nhznj4q6nv52c83l82gqj8amyj7k0";
     };
 
 
