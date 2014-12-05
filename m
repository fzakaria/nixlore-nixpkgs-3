From: "Luke Clifton" <ltclifton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Jailbreak
Date: Fri, 05 Dec 2014 08:45:19 +0000
Message-ID: <5231.patch.d779ff5d5c3f@nixpkgs.nixlore.dev>
In-Reply-To: <5231@nixpkgs.nixlore.dev>
References: <5231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5231/commits/d779ff5d5c3feaef915babf6da9d237c7a250b60
X-GitHub-Login: luke-clifton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/haskell/linear-opengl/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/haskell/linear-opengl/default.nix b/pkgs/development/libraries/haskell/linear-opengl/default.nix
index 0c36155687e0..0d2da3445a6f 100644
--- a/pkgs/development/libraries/haskell/linear-opengl/default.nix
+++ b/pkgs/development/libraries/haskell/linear-opengl/default.nix
@@ -9,6 +9,7 @@ cabal.mkDerivation (self: {
   buildDepends = [
     distributive lens linear OpenGL OpenGLRaw tagged
   ];
+  jailbreak = true;
   meta = {
     homepage = "http://www.github.com/bgamari/linear-opengl";
     description = "Isomorphisms between linear and OpenGL types";
