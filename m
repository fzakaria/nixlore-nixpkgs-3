From: "Noktum" <inoktumi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] epic-games-launcher: 0.136.1 -> 0.139.0
Date: Sun, 27 Dec 2026 20:52:27 +0000
Message-ID: <608211.patch.7781c66e61b5@nixpkgs.nixlore.dev>
In-Reply-To: <608211@nixpkgs.nixlore.dev>
References: <608211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608211/commits/7781c66e61b5796223d5a48649e377fccaaa10a5
X-GitHub-Login: Noktum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ep/epic-games-launcher/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ep/epic-games-launcher/package.nix b/pkgs/by-name/ep/epic-games-launcher/package.nix
index 776c65f96350..4efab4278d16 100644
--- a/pkgs/by-name/ep/epic-games-launcher/package.nix
+++ b/pkgs/by-name/ep/epic-games-launcher/package.nix
@@ -27,13 +27,13 @@
 
 let
   pname = "epic-games-launcher";
-  version = "0.136.1";
+  version = "0.139.0";
   # Build identifier that upstream appends to the version in the download path
-  build = "g832208c";
+  build = "g4a988bb";
 
   src = fetchurl {
     url = "https://content-download-egs.distro.on.epicgames.com/Builds/EGLv2/${version}%2B${build}/Linux/EpicGamesLauncher-x86_64.deb";
-    hash = "sha256-m1TfvszvIi4EYTlvqCjqCHjLyVbA7vADZXxIzKGgXaI=";
+    hash = "sha256-9pkGu0u60zAeh328FZ4/CwfV0SvFeRVztNmXx9qByXM=";
   };
 
   # The EOS SDK can't be packaged separately, as it's only downloadable behind a login.
