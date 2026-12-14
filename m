From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghc: 9.12.5-rc4 -> 9.12.5
Date: Mon, 14 Dec 2026 09:56:02 +0000
Message-ID: <602258.patch.089b568fa83f@nixpkgs.nixlore.dev>
In-Reply-To: <602258@nixpkgs.nixlore.dev>
References: <602258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602258/commits/089b568fa83f97214410805cd2cf8ecbba3ff949
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Announcement:
https://www.haskell.org/ghc/blog/20261213-ghc-9.12.5-released.html

Release Notes:
https://downloads.haskell.org/ghc/9.12.5/docs/users_guide/9.12.5-notes.html
---
 pkgs/development/compilers/ghc/9.12.5.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/ghc/9.12.5.nix b/pkgs/development/compilers/ghc/9.12.5.nix
index a1cc0283ab8f..5b7639851f90 100644
--- a/pkgs/development/compilers/ghc/9.12.5.nix
+++ b/pkgs/development/compilers/ghc/9.12.5.nix
@@ -1,5 +1,5 @@
 import ./common-hadrian.nix {
-  version = "9.12.4.20261102";
-  url = "https://downloads.haskell.org/~ghc/9.12.5-rc4/ghc-9.12.4.20261102-src.tar.gz";
-  sha256 = "sha256-niaQvDc3SV+rjC0vZQ7zCzhS8XtjWcausVimopPjEeA";
+  version = "9.12.5";
+  url = "https://downloads.haskell.org/~ghc/9.12.5/ghc-9.12.5-src.tar.gz";
+  sha256 = "sha256-BuS9s7HvCGbdG7EdbOVxLaHA9UDKf2HRYXBElxxFOcM=";
 }
