From: "Shaun Sharples" <shaun.sharples@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix sha256 for patch
Date: Mon, 10 Nov 2014 08:35:35 +0000
Message-ID: <4919.patch.b2e9f0906754@nixpkgs.nixlore.dev>
In-Reply-To: <4919@nixpkgs.nixlore.dev>
References: <4919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4919/commits/b2e9f0906754451817bdf80062cd4690f617c239
X-GitHub-Login: bflyblue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/haskell/wreq/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/haskell/wreq/default.nix b/pkgs/development/libraries/haskell/wreq/default.nix
index 96353311db07..c16df5863a01 100644
--- a/pkgs/development/libraries/haskell/wreq/default.nix
+++ b/pkgs/development/libraries/haskell/wreq/default.nix
@@ -23,7 +23,7 @@ cabal.mkDerivation (self: {
   doCheck = false;
   patches = [ (fetchpatch {
     url = "https://github.com/relrod/wreq/commit/9a91d57b50a09646ecbda88d126918e49aeb2de4.diff";
-    sha256 = "143a4f661pigfqqkvhjzfmg24r4j595p1fcsiqiqc763pynccgq9";
+    sha256 = "09px4hbqkc9b0ykx7alzq2llzp0nxb2c5zsbaa05rcq9cb3nrq4m";
   })];
   meta = {
     homepage = "http://www.serpentine.com/wreq";
