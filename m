From: =?utf-8?q?Christian_H=C3=B6ppner?= <christian.hoppner@serokell.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/29] Bump all-cabal-hashes
Date: Thu, 21 Feb 2019 16:07:21 +0000
Message-ID: <56157.patch.65472e347415@nixpkgs.nixlore.dev>
In-Reply-To: <56157@nixpkgs.nixlore.dev>
References: <56157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56157/commits/65472e3474159f7d788b356e86a1991d485a4997
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/misc/hackage/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/misc/hackage/default.nix b/pkgs/data/misc/hackage/default.nix
index b380eb457e9c..62c72619f37b 100644
--- a/pkgs/data/misc/hackage/default.nix
+++ b/pkgs/data/misc/hackage/default.nix
@@ -1,6 +1,6 @@
 { fetchurl }:
 
 fetchurl {
-  url = "https://github.com/commercialhaskell/all-cabal-hashes/archive/eacf720a948ab74e63318306d08c34d6fb60c4e8.tar.gz";
-  sha256 = "1cr295g610is8jm6l8z7anj7slfiks0w4x9gh5yzgkfydlgb7r4b";
+  url = "https://github.com/commercialhaskell/all-cabal-hashes/archive/a7b2b2b9017132e05ce2d06c93c4656b0809aacd.tar.gz";
+  sha256 = "0y1kf7cq3h9vs8nryaaykx4hndv523srwbzjplvmmmj5i9f26468";
 }
