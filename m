From: "Ryan Casey" <ryepdx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/18] Update geth version.
Date: Thu, 11 Aug 2016 19:33:03 +0000
Message-ID: <17670.patch.dfeccd11d1cb@nixpkgs.nixlore.dev>
In-Reply-To: <17670@nixpkgs.nixlore.dev>
References: <17670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17670/commits/dfeccd11d1cbf015e355196471a8c4488034d1a0
X-GitHub-Login: dbrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/altcoins/go-ethereum.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/altcoins/go-ethereum.nix b/pkgs/applications/altcoins/go-ethereum.nix
index 3beb38e0d2dd..999f565e42c2 100644
--- a/pkgs/applications/altcoins/go-ethereum.nix
+++ b/pkgs/applications/altcoins/go-ethereum.nix
@@ -2,7 +2,7 @@
 
 stdenv.mkDerivation rec {
   name = "go-ethereum-${version}";
-  version = "1.4.7";
+  version = "1.4.11";
   rev = "refs/tags/v${version}";
   goPackagePath = "github.com/ethereum/go-ethereum";
 
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
   src = fetchgit {
     inherit rev;
     url = "https://${goPackagePath}";
-    sha256 = "19q518kxkvrr44cvsph4wv3lr6ivqsckz1f22r62932s3sq6gyd8";
+    sha256 = "0lflsx4sx9inb9z2x9qgp98pj623wp9h3c2bjah86zqy42qwwda1";
   };
 
   buildPhase = ''
