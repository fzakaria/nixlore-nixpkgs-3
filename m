From: "Yochai" <yochai@titat.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] steam-chrootenv: added libdrm
Date: Wed, 11 Nov 2015 12:13:19 +0000
Message-ID: <10966.patch.b092d80c648d@nixpkgs.nixlore.dev>
In-Reply-To: <10966@nixpkgs.nixlore.dev>
References: <10966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10966/commits/b092d80c648d555cbbd2906d2d402f75ab2627dd
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0edcf7802e98d8f2c1d6acebfc41e9a1d62f9ae9)
---
 pkgs/games/steam/chrootenv.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/steam/chrootenv.nix b/pkgs/games/steam/chrootenv.nix
index cbf5b92760b3..b4542d4ed741 100644
--- a/pkgs/games/steam/chrootenv.nix
+++ b/pkgs/games/steam/chrootenv.nix
@@ -33,6 +33,7 @@ buildFHSUserEnv {
       # Not formally in runtime but needed by some games
       gst_all_1.gstreamer
       gst_all_1.gst-plugins-ugly
+      libdrm
 
       steamPackages.steam-runtime-wrapped
     ];
