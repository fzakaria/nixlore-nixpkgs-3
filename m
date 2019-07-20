From: "Ronald Leppink" <ronaldleppink@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minecraft-server: 1.14.3 -> 1.14.4
Date: Sat, 20 Jul 2019 17:49:13 +0000
Message-ID: <65184.patch.11534811505f@nixpkgs.nixlore.dev>
In-Reply-To: <65184@nixpkgs.nixlore.dev>
References: <65184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65184/commits/11534811505f4449925e1fce0da88033dc90fe26
X-GitHub-Login: rleppink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/minecraft-server/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/minecraft-server/default.nix b/pkgs/games/minecraft-server/default.nix
index 0210fdd055ad..4fd44880b827 100644
--- a/pkgs/games/minecraft-server/default.nix
+++ b/pkgs/games/minecraft-server/default.nix
@@ -1,11 +1,11 @@
 { stdenv, fetchurl, jre }:
 stdenv.mkDerivation rec {
   name = "minecraft-server-${version}";
-  version = "1.14.3";
+  version = "1.14.4";
 
   src = fetchurl {
-    url    = "https://launcher.mojang.com/v1/objects/d0d0fe2b1dc6ab4c65554cb734270872b72dadd6/server.jar";
-    sha256 = "0f0v0kqz2v5758551yji1vj6xf43lvbma30v3crz4h7cpzq5c8ll";
+    url    = "https://launcher.mojang.com/v1/objects/3dc3d84a581f14691199cf6831b71ed1296a9fdf/server.jar";
+    sha256 = "0aapiwgx9bmnwgmrra9459qfl9bw8q50sja4lhhr64kf7amyvkay";
   };
 
   preferLocalBuild = true;
