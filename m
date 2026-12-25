From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/37] apidog: 2.8.56 -> 2.8.58
Date: Fri, 25 Dec 2026 15:54:25 +0000
Message-ID: <607269.patch.de0139313944@nixpkgs.nixlore.dev>
In-Reply-To: <607269@nixpkgs.nixlore.dev>
References: <607269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607269/commits/de013931394483157be7a5bb03080f613830d4b2
X-GitHub-Login: curoky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apidog/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ap/apidog/package.nix b/pkgs/by-name/ap/apidog/package.nix
index 2d472e5175a8..433cd66f2f82 100644
--- a/pkgs/by-name/ap/apidog/package.nix
+++ b/pkgs/by-name/ap/apidog/package.nix
@@ -7,11 +7,11 @@
 
 appimageTools.wrapType2 (finalAttrs: {
   pname = "apidog";
-  version = "2.8.56";
+  version = "2.8.58";
 
   src = fetchurl {
     url = "https://file-assets.apidog.com/download/${finalAttrs.version}/Apidog-${finalAttrs.version}.AppImage";
-    hash = "sha256-4FPl/1HJbEXCXABse3w7Nw+47VMdea+1+3BjMwPLevU=";
+    hash = "sha256-fotUhEk90WxWihzjejYtC5kkkO9rOitlGcDJxAs5+1Y=";
   };
 
   extraPkgs = pkgs: [
