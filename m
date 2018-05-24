From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] all-cabal-hashes: update Hackage snapshot to latest version
Date: Thu, 24 May 2018 22:13:53 +0000
Message-ID: <41060.patch.eabc2e65071e@nixpkgs.nixlore.dev>
In-Reply-To: <41060@nixpkgs.nixlore.dev>
References: <41060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41060/commits/eabc2e65071e9fbe089e21be89a5208a2e20cd59
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bd60d9a6bbb0bb5ba009f9f7dea9215ac8c3b4ae)
---
 pkgs/data/misc/hackage/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/misc/hackage/default.nix b/pkgs/data/misc/hackage/default.nix
index 6fa8f109e94a..e2f14a059c24 100644
--- a/pkgs/data/misc/hackage/default.nix
+++ b/pkgs/data/misc/hackage/default.nix
@@ -1,6 +1,6 @@
 { fetchurl }:
 
 fetchurl {
-  url = "https://github.com/commercialhaskell/all-cabal-hashes/archive/8e0e92e4c9aea65e8af3aa0c15ee49231dcb0433.tar.gz";
-  sha256 = "0n6sliykb5li2nn7x6gwq5wms9wx90c03498cd9baf4571hb6jwa";
+  url = "https://github.com/commercialhaskell/all-cabal-hashes/archive/810aa8e3848857c1158ded74a52159220119d188.tar.gz";
+  sha256 = "1s4x3ipn2san4rvfagmczdn70rhygpwwdmz0pqvy7q4rmgxy9x1i";
 }
