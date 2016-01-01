From: "Chris Hodapp" <Hodapp87@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fixed two intra-page links to headers
Date: Fri, 01 Jan 2016 06:25:21 +0000
Message-ID: <12056.patch.c2b0551e42a9@nixpkgs.nixlore.dev>
In-Reply-To: <12056@nixpkgs.nixlore.dev>
References: <12056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12056/commits/c2b0551e42a93a4dc519b1c70bf9334a4ea34c08
X-GitHub-Login: Hodapp87
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/haskell-users-guide.md | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/doc/haskell-users-guide.md b/doc/haskell-users-guide.md
index b11e4cf09f84..dd338869bca3 100644
--- a/doc/haskell-users-guide.md
+++ b/doc/haskell-users-guide.md
@@ -52,7 +52,7 @@ package `haskell-pandoc`, for example, installs both a library and an
 application. You can install and use Haskell executables just like any other
 program in Nixpkgs, but using Haskell libraries for development is a bit
 trickier and we'll address that subject in great detail in section [How to
-create a development environment].
+create a development environment](#how-to-create-a-development-environment).
 
 Attribute paths are deterministic inside of Nixpkgs, but the path necessary to
 reach Nixpkgs varies from system to system. We dodged that problem by giving
@@ -117,9 +117,10 @@ Also, the attributes `haskell.compiler.ghcXYC` and
 
 ### How to install a compiler
 
-A simple development environment consists of a Haskell compiler and the tool
-`cabal-install`, and we saw in section [How to install Haskell packages] how
-you can install those programs into your user profile:
+A simple development environment consists of a Haskell compiler and
+the tool `cabal-install`, and we saw in section
+[How to install Haskell packages](#how-to-install-haskell-packages)
+how you can install those programs into your user profile:
 
     $ nix-env -f "<nixpkgs>" -iA haskellPackages.ghc haskellPackages.cabal-install
 
