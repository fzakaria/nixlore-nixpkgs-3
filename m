From: "Roelof Wobben" <rwobben@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cinnamon-transalations working
Date: Mon, 02 Dec 2013 12:31:31 +0000
Message-ID: <1316.patch.28d24ea4ebc6@nixpkgs.nixlore.dev>
In-Reply-To: <1316@nixpkgs.nixlore.dev>
References: <1316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1316/commits/28d24ea4ebc68fe9d890ba41694549a5268fc234
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/cinnamon/cinnamon-translations.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/cinnamon/cinnamon-translations.nix b/pkgs/desktops/cinnamon/cinnamon-translations.nix
index 09e656943ad4..2d396947b893 100644
--- a/pkgs/desktops/cinnamon/cinnamon-translations.nix
+++ b/pkgs/desktops/cinnamon/cinnamon-translations.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
   installPhase =
     ''
       mkdir -pv $out/usr/share/cinnamon/locale
-      cp -Rp mo-export/* $out/usr/share/cinnamon/locale/
+      cp -av mo-export/* $out/usr/share/cinnamon/locale/
     '';
 
   meta = {
