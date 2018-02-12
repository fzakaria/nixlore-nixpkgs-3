From: "George Wilson" <george@wils.online>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hackage: update all-cabal-hashes snapshot to Hackage at 2018-02-12T02:28:56Z
Date: Mon, 12 Feb 2018 04:09:46 +0000
Message-ID: <34871.patch.1e22b57cc8c7@nixpkgs.nixlore.dev>
In-Reply-To: <34871@nixpkgs.nixlore.dev>
References: <34871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34871/commits/1e22b57cc8c7ed40aaec61e8e274530182251532
X-GitHub-Login: gwils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 85701a15ae86f627e1fa07cff5fd9e8af31d68a5)
Reason: I want to be able to use newer packages with callHackage
---
 pkgs/data/misc/hackage/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/misc/hackage/default.nix b/pkgs/data/misc/hackage/default.nix
index 91d38f3537e0..7f7932d01b4f 100644
--- a/pkgs/data/misc/hackage/default.nix
+++ b/pkgs/data/misc/hackage/default.nix
@@ -1,6 +1,6 @@
 { fetchurl }:
 
 fetchurl {
-  url = "https://github.com/commercialhaskell/all-cabal-hashes/archive/5e87c40f2cd96bd5dd953758e82f302107c7895e.tar.gz";
-  sha256 = "0hjkddda9mdm21nb9bkhr9n5r9jllisif1qmzha91a9cps5w1mx5";
+  url = "https://github.com/commercialhaskell/all-cabal-hashes/archive/4c8b3501ea6fc9f41cd192ddc08e2d9583a1e679.tar.gz";
+  sha256 = "0aa4pimgllqgn8bcy2p2cdwbpz6s6wk8j41w35jvzaqfj15gysnq";
 }
