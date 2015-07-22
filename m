From: "Yochai" <yochai@titat.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Steam: removed flashplayer
Date: Wed, 22 Jul 2015 09:33:41 +0000
Message-ID: <8945.patch.dfc53b1bac19@nixpkgs.nixlore.dev>
In-Reply-To: <8945@nixpkgs.nixlore.dev>
References: <8945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8945/commits/dfc53b1bac1930acb0d823c774187999539200b9
X-GitHub-Login: yochai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/steam/chrootenv.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/games/steam/chrootenv.nix b/pkgs/games/steam/chrootenv.nix
index ff4b104059d7..d1aa125169e0 100644
--- a/pkgs/games/steam/chrootenv.nix
+++ b/pkgs/games/steam/chrootenv.nix
@@ -60,8 +60,6 @@ buildFHSUserEnv {
       pkgs.openal
       pkgs.libpulseaudio
 
-      pkgs.flashplayer
-
       pkgs.gst_all_1.gst-plugins-ugly # "Audiosurf 2" needs this
     ];
 
