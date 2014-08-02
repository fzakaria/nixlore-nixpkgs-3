From: "System administrator" <robberer@freakmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix typo
Date: Sat, 02 Aug 2014 13:44:42 +0000
Message-ID: <3435.patch.e17193982d7a@nixpkgs.nixlore.dev>
In-Reply-To: <3435@nixpkgs.nixlore.dev>
References: <3435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3435/commits/e17193982d7a9a290c465a2c39017c0e335480fd
X-GitHub-Login: robberer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/astromenace/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/astromenace/default.nix b/pkgs/games/astromenace/default.nix
index cb087320b6e9..a2897a795e84 100644
--- a/pkgs/games/astromenace/default.nix
+++ b/pkgs/games/astromenace/default.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Hardcore 3D space shooter with spaceship upgrade possibilities.";
     homepage = http://www.viewizard.com/;
-    license = stdenv.lib.licenses.gpl3
+    license = stdenv.lib.licenses.gpl3;
     platforms = stdenv.lib.platforms.linux;
   };
 }
