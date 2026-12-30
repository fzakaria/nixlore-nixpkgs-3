From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apidog: 2.8.58 -> 2.8.59
Date: Wed, 30 Dec 2026 09:43:10 +0000
Message-ID: <609365.patch.b8bc5696c65b@nixpkgs.nixlore.dev>
In-Reply-To: <609365@nixpkgs.nixlore.dev>
References: <609365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609365/commits/b8bc5696c65b3e204daf336c6e2b8b504a5259a3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apidog/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ap/apidog/package.nix b/pkgs/by-name/ap/apidog/package.nix
index 433cd66f2f82..c27931fa7bb8 100644
--- a/pkgs/by-name/ap/apidog/package.nix
+++ b/pkgs/by-name/ap/apidog/package.nix
@@ -7,11 +7,11 @@
 
 appimageTools.wrapType2 (finalAttrs: {
   pname = "apidog";
-  version = "2.8.58";
+  version = "2.8.59";
 
   src = fetchurl {
     url = "https://file-assets.apidog.com/download/${finalAttrs.version}/Apidog-${finalAttrs.version}.AppImage";
-    hash = "sha256-fotUhEk90WxWihzjejYtC5kkkO9rOitlGcDJxAs5+1Y=";
+    hash = "sha256-Zmb1ZQj8A/zAuDaLSG88Rbd81pBtbQzMWHHkekIO7ks=";
   };
 
   extraPkgs = pkgs: [
