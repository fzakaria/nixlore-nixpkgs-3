From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kodiPackages.upnext: 1.4.1 -> 1.5.1
Date: Tue, 22 Dec 2026 05:29:43 +0000
Message-ID: <605861.patch.305b9cec4a8e@nixpkgs.nixlore.dev>
In-Reply-To: <605861@nixpkgs.nixlore.dev>
References: <605861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605861/commits/305b9cec4a8ed6f985c10b3a69399bda72bc696f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/kodi/addons/upnext/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/kodi/addons/upnext/default.nix b/pkgs/applications/video/kodi/addons/upnext/default.nix
index aa3c1c2f6b10..e80e342e9a1d 100644
--- a/pkgs/applications/video/kodi/addons/upnext/default.nix
+++ b/pkgs/applications/video/kodi/addons/upnext/default.nix
@@ -9,11 +9,11 @@
 buildKodiAddon rec {
   pname = "upnext";
   namespace = "service.upnext";
-  version = "1.4.1";
+  version = "1.5.1";
 
   src = fetchzip {
     url = "https://mirrors.kodi.tv/addons/${lib.toLower rel}/${namespace}/${namespace}-${version}.zip";
-    hash = "sha256-QSgib0iEN8EumzIbxbE7jQrwAupAdDgI2YLvFHK6xMs=";
+    hash = "sha256-fBEeExfoKvhnIduZlfqUI0zsDyBSS87N7q0rdzTHnPU=";
   };
 
   passthru = {
