From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pokemmo: 35119 -> 36321
Date: Sat, 26 Dec 2026 04:38:20 +0000
Message-ID: <607513.patch.49405e7deeb4@nixpkgs.nixlore.dev>
In-Reply-To: <607513@nixpkgs.nixlore.dev>
References: <607513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607513/commits/49405e7deeb49e0833e6c9c3c7e4aa2f454825d5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pokemmo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/po/pokemmo/package.nix b/pkgs/by-name/po/pokemmo/package.nix
index d141ead4f1d9..a91f4d3db106 100644
--- a/pkgs/by-name/po/pokemmo/package.nix
+++ b/pkgs/by-name/po/pokemmo/package.nix
@@ -38,7 +38,7 @@ stdenvNoCC.mkDerivation (
   finalAttrs:
   {
     pname = "pokemmo";
-    version = "35119"; # https://dl.pokemmo.com/live/current/revision.txt
+    version = "36321"; # https://dl.pokemmo.com/live/current/revision.txt
     __structuredAttrs = true;
     strictDeps = true;
 
@@ -46,12 +46,12 @@ stdenvNoCC.mkDerivation (
       if stdenvNoCC.hostPlatform.isDarwin then
         fetchurl {
           url = "https://dl.pokemmo.com/PokeMMO-v${launcherVersion}.dmg";
-          hash = "sha256:16wgkjyfs61ywmpa9r7y8s7x30zz2pr7k6kj4xic4s5ibnnjz1fr";
+          hash = "sha256-2YUvrV2xaMJiJ3KaefIV/4PRj0b+5KRu5T4Y7bycj5s=";
         }
       else
         fetchurl {
           url = "https://dl.pokemmo.com/PokeMMO-Client.zip?r=${finalAttrs.version}";
-          hash = "sha256-xPd2yH6Xnl2Ih1oW7OImhXh+2to800BI/Llqx3ouBpA=";
+          hash = "sha256-FH/hfan1pkx8LaFwtaFl7HXuiGFidHdEURJbo/S+HgI=";
         };
 
     desktopItems = [
