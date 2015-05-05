From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] configuration-hackage2nix.yaml: disable broken builds
Date: Tue, 05 May 2015 10:08:14 +0000
Message-ID: <7701.patch.f5c95fc1b297@nixpkgs.nixlore.dev>
In-Reply-To: <7701@nixpkgs.nixlore.dev>
References: <7701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7701/commits/f5c95fc1b29721dbaa0edfa7a9322eb22f1e816d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index ecfc08b1d390..3d87f86f4ab2 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -625,7 +625,7 @@ dont-distribute-packages:
   clafer:                                       [ i686-linux, x86_64-darwin, x86_64-linux ]
   claferIG:                                     [ i686-linux, x86_64-darwin, x86_64-linux ]
   claferwiki:                                   [ i686-linux, x86_64-darwin, x86_64-linux ]
-  clang-pure:                                   [ x86_64-darwin ]
+  clang-pure:                                   [ i686-linux, x86_64-darwin, x86_64-linux ]
   CLASE:                                        [ i686-linux, x86_64-darwin, x86_64-linux ]
   clash-prelude-quickcheck:                     [ i686-linux, x86_64-darwin, x86_64-linux ]
   clash:                                        [ i686-linux, x86_64-darwin, x86_64-linux ]
