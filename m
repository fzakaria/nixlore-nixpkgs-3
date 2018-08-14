From: "Vanessa McHale" <vanessa.mchale@iohk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bump language-ats to 1.7.0.1
Date: Tue, 14 Aug 2018 04:05:19 +0000
Message-ID: <45007.patch.1759245c43ee@nixpkgs.nixlore.dev>
In-Reply-To: <45007@nixpkgs.nixlore.dev>
References: <45007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45007/commits/1759245c43ee7b620c25af980bbb8cf49b210fca
X-GitHub-Login: vmchale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/hackage-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 21660cfb7d2d..6e739e82d354 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -125941,7 +125941,7 @@ self: {
      }:
      mkDerivation {
        pname = "language-ats";
-       version = "1.5.0.0";
+       version = "1.7.0.1";
        sha256 = "1rh5dmgqw1r6k9cc81spd7rzl3nhaijiyf4s2dvfshbaayn2v10r";
        enableSeparateDataOutput = true;
        libraryHaskellDepends = [
