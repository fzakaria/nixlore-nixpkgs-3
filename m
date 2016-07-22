From: "Gabriel Ebner" <gebner@gebner.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/51] configuration-hackage2nix.yaml: re-enable ghc-mod
Date: Fri, 22 Jul 2016 12:50:01 +0000
Message-ID: <17172.patch.73aadc309512@nixpkgs.nixlore.dev>
In-Reply-To: <17172@nixpkgs.nixlore.dev>
References: <17172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17172/commits/73aadc309512d5c3bbcc14956a4b43642ecca2c1
X-GitHub-Login: cko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index f4d649c3d1f9..9120297c5744 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -1524,7 +1524,6 @@ dont-distribute-packages:
   ghc-generic-instances:                        [ i686-linux, x86_64-linux ]
   ghc-heap-view:                                [ i686-linux, x86_64-linux ]
   ghc-imported-from:                            [ i686-linux, x86_64-linux ]
-  ghc-mod:                                      [ i686-linux, x86_64-linux ]
   ghc-parser:                                   [ i686-linux, x86_64-linux ]
   ghc-pkg-autofix:                              [ i686-linux, x86_64-linux ]
   ghc-pkg-lib:                                  [ i686-linux, x86_64-linux ]
