From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kodiPackages.arteplussept: 2.1.0 -> 2.1.1
Date: Tue, 22 Dec 2026 01:30:10 +0000
Message-ID: <605800.patch.0c5cf1a9c653@nixpkgs.nixlore.dev>
In-Reply-To: <605800@nixpkgs.nixlore.dev>
References: <605800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605800/commits/0c5cf1a9c6533adfab3d7d0c6e7bd64c76253364
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/kodi/addons/arteplussept/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/kodi/addons/arteplussept/default.nix b/pkgs/applications/video/kodi/addons/arteplussept/default.nix
index 037f1002e039..c4184cd6aae0 100644
--- a/pkgs/applications/video/kodi/addons/arteplussept/default.nix
+++ b/pkgs/applications/video/kodi/addons/arteplussept/default.nix
@@ -12,11 +12,11 @@
 buildKodiAddon rec {
   pname = "arteplussept";
   namespace = "plugin.video.arteplussept";
-  version = "2.1.0";
+  version = "2.1.1";
 
   src = fetchzip {
     url = "https://mirrors.kodi.tv/addons/${lib.toLower rel}/${namespace}/${namespace}-${version}.zip";
-    hash = "sha256-YURX/fJ4fjDNFv4NN0lf2xVFvI4zH6V0yeqnWEVvMhE=";
+    hash = "sha256-DZJkCqoFIydUJnTfXxlHAnrUtuAZtIMRyiFpftPojYA=";
   };
 
   propagatedBuildInputs = [
