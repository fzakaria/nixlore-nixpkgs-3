From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] ghc: 9.12.5-rc5 -> 9.12.5
Date: Thu, 24 Dec 2026 09:42:25 +0000
Message-ID: <606832.patch.0c962cdc026f@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/0c962cdc026f7b2183884196fa51953a1b6accb7
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094225.AIpqQCo61nGPGRaoJEuT35ZJIKsTwMo1CEsJHGWW3hE@z>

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
