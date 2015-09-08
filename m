From: "Yochai" <yochai@titat.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steam: added libdrm to chrootenv.
Date: Tue, 08 Sep 2015 17:47:45 +0000
Message-ID: <9728.patch.0684ac10c81d@nixpkgs.nixlore.dev>
In-Reply-To: <9728@nixpkgs.nixlore.dev>
References: <9728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9728/commits/0684ac10c81db63d2d26ed802b0c8b9b4580f03f
X-GitHub-Login: yochai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/steam/chrootenv.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/steam/chrootenv.nix b/pkgs/games/steam/chrootenv.nix
index 9eca9c127df3..b9d13265ce76 100644
--- a/pkgs/games/steam/chrootenv.nix
+++ b/pkgs/games/steam/chrootenv.nix
@@ -51,6 +51,7 @@ buildFHSUserEnv {
       pkgs.mesa
       pkgs.SDL
       pkgs.SDL2
+      pkgs.libdrm
 
       pkgs.libgcrypt
       pkgs.zlib
