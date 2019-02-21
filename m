From: =?utf-8?q?Christian_H=C3=B6ppner?= <christian.hoppner@serokell.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/29] Bump all-cabal-hashes
Date: Thu, 21 Feb 2019 16:07:20 +0000
Message-ID: <56157.patch.32039a6feda1@nixpkgs.nixlore.dev>
In-Reply-To: <56157@nixpkgs.nixlore.dev>
References: <56157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56157/commits/32039a6feda165542e547f3e347469d6fd0fb657
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/misc/hackage/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/misc/hackage/default.nix b/pkgs/data/misc/hackage/default.nix
index d9defae9448b..b380eb457e9c 100644
--- a/pkgs/data/misc/hackage/default.nix
+++ b/pkgs/data/misc/hackage/default.nix
@@ -1,6 +1,6 @@
 { fetchurl }:
 
 fetchurl {
-  url = "https://github.com/commercialhaskell/all-cabal-hashes/archive/56a8e992cb300266eb6d1a181884bd765309d9be.tar.gz";
-  sha256 = "1vvf5qpm63n9ri02m0xbwiinsx9awxixswi6q54n8431r3ywlgdw";
+  url = "https://github.com/commercialhaskell/all-cabal-hashes/archive/eacf720a948ab74e63318306d08c34d6fb60c4e8.tar.gz";
+  sha256 = "1cr295g610is8jm6l8z7anj7slfiks0w4x9gh5yzgkfydlgb7r4b";
 }
