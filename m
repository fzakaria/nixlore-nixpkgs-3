From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ghc: 9.12.5-rc5 -> 9.12.5
Date: Mon, 14 Dec 2026 10:13:35 +0000
Message-ID: <602264.patch.87a03cd6dd7d@nixpkgs.nixlore.dev>
In-Reply-To: <602264@nixpkgs.nixlore.dev>
References: <602264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602264/commits/87a03cd6dd7dce82b8d7cb7e4d6b4e7f419b28b3
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Announcement:
https://www.haskell.org/ghc/blog/20261213-ghc-9.12.5-released.html

Release Notes:
https://downloads.haskell.org/ghc/9.12.5/docs/users_guide/9.12.5-notes.html

(cherry picked from commit 089b568fa83f97214410805cd2cf8ecbba3ff949)
---
 pkgs/development/compilers/ghc/9.12.5.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/ghc/9.12.5.nix b/pkgs/development/compilers/ghc/9.12.5.nix
index cd20b2e4b539..5b7639851f90 100644
--- a/pkgs/development/compilers/ghc/9.12.5.nix
+++ b/pkgs/development/compilers/ghc/9.12.5.nix
@@ -1,5 +1,5 @@
 import ./common-hadrian.nix {
-  version = "9.12.4.20261118";
-  url = "https://downloads.haskell.org/ghc/9.12.5-rc5/ghc-9.12.4.20261118-src.tar.xz";
-  sha256 = "571e87e2b367aeb9becc89a9b71054efae1698c12fc04119597c8431f10510b3";
+  version = "9.12.5";
+  url = "https://downloads.haskell.org/~ghc/9.12.5/ghc-9.12.5-src.tar.gz";
+  sha256 = "sha256-BuS9s7HvCGbdG7EdbOVxLaHA9UDKf2HRYXBElxxFOcM=";
 }
