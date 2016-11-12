From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.hakyll: 4.9.0.0 -> 4.9.1.0
Date: Sat, 12 Nov 2016 13:14:37 +0000
Message-ID: <20362.patch.1b90a50ca00b@nixpkgs.nixlore.dev>
In-Reply-To: <20362@nixpkgs.nixlore.dev>
References: <20362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20362/commits/1b90a50ca00b7738fe403af74c6a888b0e911d0d
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes issue #20217.
---
 pkgs/development/haskell-modules/hackage-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index d488d9741f3e..0b4392774a12 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -76859,8 +76859,8 @@ self: {
      }:
      mkDerivation {
        pname = "hakyll";
-       version = "4.9.0.0";
-       sha256 = "6c21697efaf30166a1afc508f1122e2b828ade9d8d4d53408b13c1216337295e";
+       version = "4.9.1.0";
+       sha256 = "47f5b2eb038be6cf8a2fbb0eb3fa012b687ed06104b59169c39bf4662c87bf84";
        isLibrary = true;
        isExecutable = true;
        libraryHaskellDepends = [
