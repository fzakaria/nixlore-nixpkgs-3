From: =?utf-8?q?Christian_H=C3=B6ppner?= <christian.hoppner@serokell.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/29] Bump all-cabal-hashes
Date: Thu, 21 Feb 2019 16:07:19 +0000
Message-ID: <56157.patch.a5773c143b59@nixpkgs.nixlore.dev>
In-Reply-To: <56157@nixpkgs.nixlore.dev>
References: <56157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56157/commits/a5773c143b595270ee835eaf9388ee10b54b8814
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/misc/hackage/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/misc/hackage/default.nix b/pkgs/data/misc/hackage/default.nix
index b567f27a92bd..d9defae9448b 100644
--- a/pkgs/data/misc/hackage/default.nix
+++ b/pkgs/data/misc/hackage/default.nix
@@ -1,6 +1,6 @@
 { fetchurl }:
 
 fetchurl {
-  url = "https://github.com/commercialhaskell/all-cabal-hashes/archive/2a8760e4bcbc850c966cb4caaf212b34e390e84d.tar.gz";
-  sha256 = "047fa8vyw79adim6izk4y035z53dr9chnrambp7bfswbqz78jm8i";
+  url = "https://github.com/commercialhaskell/all-cabal-hashes/archive/56a8e992cb300266eb6d1a181884bd765309d9be.tar.gz";
+  sha256 = "1vvf5qpm63n9ri02m0xbwiinsx9awxixswi6q54n8431r3ywlgdw";
 }
