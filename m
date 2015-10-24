From: "leenaars" <michiel.ml@nlnet.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Removed empty lines and period as suggested.
Date: Sat, 24 Oct 2015 23:51:15 +0000
Message-ID: <10589.patch.63ed5102a52a@nixpkgs.nixlore.dev>
In-Reply-To: <10589@nixpkgs.nixlore.dev>
References: <10589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10589/commits/63ed5102a52aaae19764e8af45b827b28d34f9b2
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/armagetronad/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/games/armagetronad/default.nix b/pkgs/games/armagetronad/default.nix
index b1d9b5111c75..e70d4c7b5965 100644
--- a/pkgs/games/armagetronad/default.nix
+++ b/pkgs/games/armagetronad/default.nix
@@ -11,8 +11,6 @@ stdenv.mkDerivation {
   src = fetchurl {
     url = "https://launchpad.net/armagetronad/${versionMajor}/0.2.8.3.x/+download/armagetronad-${version}.src.tar.bz2";
     sha256 = "1s55irhg60fpmhy8wwxpdq7c45r1mqch6zpicyb2wf9ln60xgwnx";
-
-
   };
 
   NIX_LDFLAGS = "-lSDL_image";
@@ -22,8 +20,7 @@ stdenv.mkDerivation {
 
   meta = {
     homepage = http://armagetronad.org;
-    description = "An multiplayer networked arcade racing game in 3D similar to Tron.";
+    description = "An multiplayer networked arcade racing game in 3D similar to Tron";
     license = stdenv.lib.licenses.gpl2;
-
   };
 }
