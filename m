From: "Christoph Hrdinka" <c.github@hrdinka.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] steam-chrootenv: remove fontconfig from installed modules
Date: Tue, 22 Apr 2014 23:19:28 +0000
Message-ID: <2355.patch.ce1df10c73d5@nixpkgs.nixlore.dev>
In-Reply-To: <2355@nixpkgs.nixlore.dev>
References: <2355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2355/commits/ce1df10c73d51680659bf90caf2ddaf8fc9a5194
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/steam/chrootenv.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/games/steam/chrootenv.nix b/pkgs/games/steam/chrootenv.nix
index 67f69aa40670..4844e6a5c875 100644
--- a/pkgs/games/steam/chrootenv.nix
+++ b/pkgs/games/steam/chrootenv.nix
@@ -25,7 +25,6 @@ buildFHSChrootEnv {
         pkgs.pango
 
         pkgs.freetype
-        pkgs.fontconfig
         pkgs.xlibs.libICE
         pkgs.xlibs.libSM
         pkgs.xlibs.libX11
