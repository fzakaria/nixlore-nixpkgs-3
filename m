From: "Henri Jones" <henri.jones@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.sbv: remove from list of broken packages
Date: Mon, 02 Dec 2019 23:39:03 +0000
Message-ID: <74870.patch.cbfed4e52b5e@nixpkgs.nixlore.dev>
In-Reply-To: <74870@nixpkgs.nixlore.dev>
References: <74870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74870/commits/cbfed4e52b5e34c94a41de8c2d9aa6ddbad11c66
X-GitHub-Login: h-jones-uk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index b8b38c770435..3f2627fe2454 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -8657,7 +8657,6 @@ broken-packages:
   - savage
   - sax
   - SBench
-  - sbv
   - sbvPlugin
   - sc2-lowlevel
   - sc2-proto
