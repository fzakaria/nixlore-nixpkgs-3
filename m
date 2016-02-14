From: "John Ericson" <Ericson2314@yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: Fix URL to ghc-paths patch
Date: Sun, 14 Feb 2016 01:13:53 +0000
Message-ID: <12986.patch.e7565363921e@nixpkgs.nixlore.dev>
In-Reply-To: <12986@nixpkgs.nixlore.dev>
References: <12986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12986/commits/e7565363921eb4a8041fecaeb5a2d717ab3232b0
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/haskell-users-guide.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/haskell-users-guide.md b/doc/haskell-users-guide.md
index b11e4cf09f84..b9b2fe9e3bc9 100644
--- a/doc/haskell-users-guide.md
+++ b/doc/haskell-users-guide.md
@@ -234,7 +234,7 @@ library promises to give its users access to GHC's installation paths. Only,
 the library can't possible know that path when it's compiled, because the path
 GHC considers its own is determined only much later, when the user configures
 it through `ghcWithPackages`. So we [patched
-ghc-paths](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/ghc-paths-nix.patch)
+ghc-paths](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/patches/ghc-paths-nix.patch)
 to return the paths found in those environment variables at run-time rather
 than trying to guess them at compile-time.
 
