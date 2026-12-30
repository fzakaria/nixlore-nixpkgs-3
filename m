From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libnsfb: 0.2.2 -> 0.2.3
Date: Wed, 30 Dec 2026 12:55:32 +0000
Message-ID: <609417.patch.7ec6da546ed5@nixpkgs.nixlore.dev>
In-Reply-To: <609417@nixpkgs.nixlore.dev>
References: <609417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609417/commits/7ec6da546ed535d5ca49621f69153938c5d9b2ea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libnsfb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libnsfb/package.nix b/pkgs/by-name/li/libnsfb/package.nix
index 7163394718d5..e539c5dca8bc 100644
--- a/pkgs/by-name/li/libnsfb/package.nix
+++ b/pkgs/by-name/li/libnsfb/package.nix
@@ -16,11 +16,11 @@ assert lib.assertOneOf "uilib" uilib [
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libnsfb";
-  version = "0.2.2";
+  version = "0.2.3";
 
   src = fetchurl {
     url = "https://download.netsurf-browser.org/libs/releases/libnsfb-${finalAttrs.version}-src.tar.gz";
-    hash = "sha256-vkRso+tU35A/LamDEdEH11dM0R9awHE+YZFW1NGeo5o=";
+    hash = "sha256-bMCy/ILBRaicbTA/4IJ25fWsnruGdVOC8CMN0aX+SBo=";
   };
 
   nativeBuildInputs = [ pkg-config ];
