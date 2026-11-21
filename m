From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] ghc: 9.12.5-rc5 -> 9.12.5
Date: Sat, 21 Nov 2026 12:31:49 +0000
Message-ID: <591265.patch.814b9e495f6a@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/814b9e495f6ac90409a93b2536460d0a5fd5a106
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Announcement:
https://www.haskell.org/ghc/blog/20261213-ghc-9.12.5-released.html

Release Notes:
https://downloads.haskell.org/ghc/9.12.5/docs/users_guide/9.12.5-notes.html

(cherry picked from commit d3fc38fc42c2070076b73f17123a0fd900484634)
---
 pkgs/development/compilers/ghc/9.12.5.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/ghc/9.12.5.nix b/pkgs/development/compilers/ghc/9.12.5.nix
index cd20b2e4b539..8cb49e0286a9 100644
--- a/pkgs/development/compilers/ghc/9.12.5.nix
+++ b/pkgs/development/compilers/ghc/9.12.5.nix
@@ -1,5 +1,4 @@
 import ./common-hadrian.nix {
-  version = "9.12.4.20261118";
-  url = "https://downloads.haskell.org/ghc/9.12.5-rc5/ghc-9.12.4.20261118-src.tar.xz";
-  sha256 = "571e87e2b367aeb9becc89a9b71054efae1698c12fc04119597c8431f10510b3";
+  version = "9.12.5";
+  sha256 = "22862dae9706c1383a4a91a5c1e2e2b00deadea61faaeb84cd199b43177ecc5b";
 }
