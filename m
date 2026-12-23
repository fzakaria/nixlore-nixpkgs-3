From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yandex-music: 5.131.0 -> 5.132.0
Date: Wed, 23 Dec 2026 20:29:23 +0000
Message-ID: <606621.patch.ee889a4f22a6@nixpkgs.nixlore.dev>
In-Reply-To: <606621@nixpkgs.nixlore.dev>
References: <606621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606621/commits/ee889a4f22a6192560125b24022229b9aaf8ee42
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yandex-music/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yandex-music/package.nix b/pkgs/by-name/ya/yandex-music/package.nix
index 7538b48d5698..007c8c3a45d7 100644
--- a/pkgs/by-name/ya/yandex-music/package.nix
+++ b/pkgs/by-name/ya/yandex-music/package.nix
@@ -10,16 +10,16 @@
   _7zz,
 }:
 let
-  version = "5.131.0";
+  version = "5.132.0";
 
   linuxSrc = fetchurl {
     url = "https://desktop.app.music.yandex.net/stable/Yandex_Music_amd64_${version}.deb";
-    hash = "sha256-7dr0g4Ylw8BmO1hsyrtxNoomt3GGq6Fh3bAnXK/6EVM=";
+    hash = "sha256-p/h2rzLNrm+wtJrp7+wL2ZsLhpIV8/KZRf6YFoqPl1E=";
   };
 
   darwinSrc = fetchurl {
     url = "https://desktop.app.music.yandex.net/stable/Yandex_Music_universal_${version}.dmg";
-    hash = "sha256-c6sCfK8Dj40mPCCan4bFdjIw35vYYfPVwJbmmZR/a2c=";
+    hash = "sha256-rZ488ExfgDMQ0o7ULH6Y/gH3WJkVqOu7cLii2Y7G4UQ=";
   };
 in
 stdenvNoCC.mkDerivation {
