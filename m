From: "Yochai" <yochai@titat.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] steam: added libdrm to chrootenv.
Date: Wed, 11 Nov 2015 12:13:11 +0000
Message-ID: <10966.patch.e8fea1e82ffd@nixpkgs.nixlore.dev>
In-Reply-To: <10966@nixpkgs.nixlore.dev>
References: <10966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10966/commits/e8fea1e82ffd827d84f8ea9d04a204261a00a4e8
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0684ac10c81db63d2d26ed802b0c8b9b4580f03f)
---
 pkgs/games/steam/chrootenv.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/steam/chrootenv.nix b/pkgs/games/steam/chrootenv.nix
index 8caf3a270d10..ffd68562dee8 100644
--- a/pkgs/games/steam/chrootenv.nix
+++ b/pkgs/games/steam/chrootenv.nix
@@ -51,6 +51,7 @@ buildFHSUserEnv {
       pkgs.mesa
       pkgs.SDL
       pkgs.SDL2
+      pkgs.libdrm
 
       pkgs.libgcrypt
       pkgs.zlib
