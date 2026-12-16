From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] epic-games-launcher: 0.129.0 -> 0.136.1
Date: Wed, 16 Dec 2026 02:56:30 +0000
Message-ID: <603038.patch.7ccd544ff130@nixpkgs.nixlore.dev>
In-Reply-To: <603038@nixpkgs.nixlore.dev>
References: <603038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603038/commits/7ccd544ff13094e61c0abb74b051a12b01080d8e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ep/epic-games-launcher/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ep/epic-games-launcher/package.nix b/pkgs/by-name/ep/epic-games-launcher/package.nix
index 2c957e44edb3..776c65f96350 100644
--- a/pkgs/by-name/ep/epic-games-launcher/package.nix
+++ b/pkgs/by-name/ep/epic-games-launcher/package.nix
@@ -27,13 +27,13 @@
 
 let
   pname = "epic-games-launcher";
-  version = "0.129.0";
+  version = "0.136.1";
   # Build identifier that upstream appends to the version in the download path
-  build = "gd00e274";
+  build = "g832208c";
 
   src = fetchurl {
     url = "https://content-download-egs.distro.on.epicgames.com/Builds/EGLv2/${version}%2B${build}/Linux/EpicGamesLauncher-x86_64.deb";
-    hash = "sha256-D5FkMIiRNiqvo3/W8OG5pxYjzop4G8yHWlGiTIJ0Ryk=";
+    hash = "sha256-m1TfvszvIi4EYTlvqCjqCHjLyVbA7vADZXxIzKGgXaI=";
   };
 
   # The EOS SDK can't be packaged separately, as it's only downloadable behind a login.
