From: "CrazedProgrammer" <crazedprogrammer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] urn: 0.7.1 -> 0.7.2
Date: Fri, 28 Dec 2018 15:52:07 +0000
Message-ID: <53015.patch.f3af4a6abca1@nixpkgs.nixlore.dev>
In-Reply-To: <53015@nixpkgs.nixlore.dev>
References: <53015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53015/commits/f3af4a6abca1203641deaf784bc69c57a20455c3
X-GitHub-Login: CrazedProgrammer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cc2573028b3f3e1983f8dbf224f50ef024d46bae)
Reason: Bugfix update.
---
 pkgs/development/compilers/urn/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/urn/default.nix b/pkgs/development/compilers/urn/default.nix
index 5add2ae4cc55..d5f0dcbec29f 100644
--- a/pkgs/development/compilers/urn/default.nix
+++ b/pkgs/development/compilers/urn/default.nix
@@ -4,7 +4,7 @@
 }:
 
 let
-  version = "0.7.1";
+  version = "0.7.2";
   # Build a sort of "union package" with all the native dependencies we
   # have: Lua (or LuaJIT), readline, etc. Then, we can depend on this
   # and refer to ${urn-rt} instead of ${lua}, ${readline}, etc.
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
     owner = "urn";
     repo = "urn";
     rev = "v${version}";
-    sha256 = "1vw0sljrczbwl7fl5d3frbpklb0larzyp7s7mwwprkb07b027sd5";
+    sha256 = "0nclr3d8ap0y5cg36i7g4ggdqci6m5q27y9f26b57km8p266kcpy";
   };
 
   buildInputs = [ makeWrapper ];
