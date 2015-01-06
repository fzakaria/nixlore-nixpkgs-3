From: "Dmitry Malikov" <malikov.d.y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.xmonadScreenshot: bump to 0.1.1.0
Date: Tue, 06 Jan 2015 11:12:21 +0000
Message-ID: <5600.patch.532da23aaf83@nixpkgs.nixlore.dev>
In-Reply-To: <5600@nixpkgs.nixlore.dev>
References: <5600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5600/commits/532da23aaf831847eb8edaa9cb0a84588707ab1d
X-GitHub-Login: dmalikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/haskell/xmonad-screenshot/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/haskell/xmonad-screenshot/default.nix b/pkgs/development/libraries/haskell/xmonad-screenshot/default.nix
index 20f8a63b7d80..80a503704cb7 100644
--- a/pkgs/development/libraries/haskell/xmonad-screenshot/default.nix
+++ b/pkgs/development/libraries/haskell/xmonad-screenshot/default.nix
@@ -4,8 +4,8 @@
 
 cabal.mkDerivation (self: {
   pname = "xmonad-screenshot";
-  version = "0.1.0.0";
-  sha256 = "0hw289czj9zm657ynl3v074knjpr30zpd66rx3wyvwgp8v1chccv";
+  version = "0.1.1.0";
+  sha256 = "1iy6c8dis5jkgamkbbgxvbajz8f03bwhwdwk46l6wvlgmb072wl4";
   buildDepends = [ gtk xmonad ];
   meta = {
     homepage = "http://github.com/supki/xmonad-screenshot";
