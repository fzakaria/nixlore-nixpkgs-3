From: "Kosyrev Serge" <_deepfire@feelingofgreen.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] circle-packing: update to 0.1.0.5
Date: Sun, 31 Jan 2016 20:06:33 +0000
Message-ID: <12731.patch.569c53a7499d@nixpkgs.nixlore.dev>
In-Reply-To: <12731@nixpkgs.nixlore.dev>
References: <12731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12731/commits/569c53a7499da088e31bb3ad5db685ad76a6b3f4
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/hackage-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 6112997fc01b..7096cc5a60ee 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -45823,8 +45823,8 @@ self: {
     ({ mkDerivation, base }:
      mkDerivation {
        pname = "circle-packing";
-       version = "0.1.0.4";
-       sha256 = "fbf504b60e14397bb3e45a087e741e579d66018eb83f986c25ff2c39e1f7daeb";
+       version = "0.1.0.5";
+       sha256 = "17sw5wy76hdk34nldcd44sqbf5fdhwii0racpd3zfrkad77d26h4";
        libraryHaskellDepends = [ base ];
        description = "Simple heuristic for packing discs of varying radii in a circle";
        license = stdenv.lib.licenses.bsd3;
