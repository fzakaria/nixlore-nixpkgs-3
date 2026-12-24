From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proxyman: 26.4.0 -> 26.6.0
Date: Thu, 24 Dec 2026 20:57:10 +0000
Message-ID: <607042.patch.58ab62f49877@nixpkgs.nixlore.dev>
In-Reply-To: <607042@nixpkgs.nixlore.dev>
References: <607042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607042/commits/58ab62f49877b7dcf3f0046713316931c459ed9a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proxyman/linux.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/proxyman/linux.nix b/pkgs/by-name/pr/proxyman/linux.nix
index 634d6afb8bdc..0c594773df4a 100644
--- a/pkgs/by-name/pr/proxyman/linux.nix
+++ b/pkgs/by-name/pr/proxyman/linux.nix
@@ -7,11 +7,11 @@
   meta,
 }:
 let
-  version = "26.4.0";
+  version = "26.6.0";
 
   src = fetchurl {
     url = "https://github.com/ProxymanApp/proxyman-windows-linux/releases/download/${version}/Proxyman-${version}.AppImage";
-    hash = "sha256-aX59/dasMe06gfAK7fCvx78mUCfDjoGcINJ97+QYyhQ=";
+    hash = "sha256-MP3Ny0+MF3jFY6MgwMPM9Hm/BA7RqD+6jsAp3Yxkm/c=";
   };
 
   appimageContents = appimageTools.extract {
