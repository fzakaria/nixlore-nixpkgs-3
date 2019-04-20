From: "Scott Olson" <scott@solson.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wla-dx-git: 2017-06-05 -> 2019-03-10
Date: Sat, 20 Apr 2019 21:13:25 +0000
Message-ID: <59935.patch.f2f71b642bd4@nixpkgs.nixlore.dev>
In-Reply-To: <59935@nixpkgs.nixlore.dev>
References: <59935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59935/commits/f2f71b642bd4b17e2cc075ae26ed86a4ed55c5a9
X-GitHub-Login: solson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/wla-dx/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/wla-dx/default.nix b/pkgs/development/compilers/wla-dx/default.nix
index 78df2583140b..e4dc2e659430 100644
--- a/pkgs/development/compilers/wla-dx/default.nix
+++ b/pkgs/development/compilers/wla-dx/default.nix
@@ -1,14 +1,14 @@
 {stdenv, fetchFromGitHub, cmake}:
 
 stdenv.mkDerivation rec {
-  version = "2017-06-05";
+  version = "2019-03-10";
   name = "wla-dx-git-${version}";
 
   src = fetchFromGitHub {
     owner = "vhelin";
     repo = "wla-dx";
-    rev = "ae6843f9711cbc2fa6dd8c200877b40bd2bcad7f";
-    sha256 = "09c2kz12ld97ad41j6r8r65jknllrak1x8r43fgr26x7hdlxz5c6";
+    rev = "893102a51f916de429f1ef348bc9d1f5e022dee1";
+    sha256 = "10nna00p0jsnx5cp6g8555ssszqznp5lqv5299cznjdhpjp9m27s";
   };
 
   hardeningDisable = [ "format" ];
