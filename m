From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] hackage: update db snapshot
Date: Fri, 02 Mar 2018 09:02:41 +0000
Message-ID: <36204.patch.64e0f199bc99@nixpkgs.nixlore.dev>
In-Reply-To: <36204@nixpkgs.nixlore.dev>
References: <36204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36204/commits/64e0f199bc997c3e98b484ea77056d11d1a7e3bd
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/misc/hackage/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/misc/hackage/default.nix b/pkgs/data/misc/hackage/default.nix
index 7f7932d01b4f..432640abb558 100644
--- a/pkgs/data/misc/hackage/default.nix
+++ b/pkgs/data/misc/hackage/default.nix
@@ -1,6 +1,6 @@
 { fetchurl }:
 
 fetchurl {
-  url = "https://github.com/commercialhaskell/all-cabal-hashes/archive/4c8b3501ea6fc9f41cd192ddc08e2d9583a1e679.tar.gz";
-  sha256 = "0aa4pimgllqgn8bcy2p2cdwbpz6s6wk8j41w35jvzaqfj15gysnq";
+  url = "https://github.com/commercialhaskell/all-cabal-hashes/archive/feb92dae1ac8b10f66a7ddb0dc4bbbe5ed69b274.tar.gz";
+  sha256 = "1prr20qayajvwfhgchjghrw1q2iijyzdflhg8m4hgicf3l8ydp0x";
 }
