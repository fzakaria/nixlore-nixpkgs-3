From: "Jos van den Oever" <jos@vandenoever.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yesod-bin: yesod-bin: 1.4.18.5 -> 1.4.18.7
Date: Fri, 07 Oct 2016 14:11:51 +0000
Message-ID: <19329.patch.15efd09554a0@nixpkgs.nixlore.dev>
In-Reply-To: <19329@nixpkgs.nixlore.dev>
References: <19329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19329/commits/15efd09554a00503fb1f6d4c4997cad94679e839
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix to work with GHC 8.0.1
---
 pkgs/development/haskell-modules/hackage-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 229b4d482a01..ed145854c7ea 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -180072,8 +180072,8 @@ self: {
      }:
      mkDerivation {
        pname = "yesod-bin";
-       version = "1.4.18.5";
-       sha256 = "80dff2cb2a45def4e0479d7a9c01cd468e5f324696770e2f27be509073193cd8";
+       version = "1.4.18.7";
+       sha256 = "15pd07fyzj4i6yr2al9g17ap5hbvd6blmavd8dh6jzdkqy5zqxgz";
        isLibrary = false;
        isExecutable = true;
        executableHaskellDepends = [
