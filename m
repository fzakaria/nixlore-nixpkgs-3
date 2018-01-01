From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] vaapiVdpau: Updates homepage URL.
Date: Mon, 01 Jan 2018 04:12:19 +0000
Message-ID: <33263.patch.6411e1304c1a@nixpkgs.nixlore.dev>
In-Reply-To: <33263@nixpkgs.nixlore.dev>
References: <33263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33263/commits/6411e1304c1ad5ff7c3576feaa174a43667ff0b1
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit automatically fixes the following problem:

> Homepage link "http://cgit.freedesktop.org/vaapi/vdpau-driver/" is a permanent
> redirect to "https://cgit.freedesktop.org/vaapi/vdpau-driver/" and should be
> updated

(Commit automatically made using repology-autofixer)
---
 pkgs/development/libraries/vaapi-vdpau/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/vaapi-vdpau/default.nix b/pkgs/development/libraries/vaapi-vdpau/default.nix
index 4522ecc1bb63..f0089110c3c8 100644
--- a/pkgs/development/libraries/vaapi-vdpau/default.nix
+++ b/pkgs/development/libraries/vaapi-vdpau/default.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
 
 
   meta = {
-    homepage = http://cgit.freedesktop.org/vaapi/vdpau-driver/;
+    homepage = https://cgit.freedesktop.org/vaapi/vdpau-driver/;
     license = stdenv.lib.licenses.gpl2Plus;
     description = "VDPAU driver for the VAAPI library";
     platforms = stdenv.lib.platforms.linux;
