From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cubelify: 1.25.14 -> 1.25.15
Date: Tue, 22 Dec 2026 06:10:40 +0000
Message-ID: <605868.patch.7a1713014339@nixpkgs.nixlore.dev>
In-Reply-To: <605868@nixpkgs.nixlore.dev>
References: <605868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605868/commits/7a17130143394668719bec8b188910520d414ccd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cubelify/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cu/cubelify/package.nix b/pkgs/by-name/cu/cubelify/package.nix
index 73a472c62f9c..306b54f0c6b8 100644
--- a/pkgs/by-name/cu/cubelify/package.nix
+++ b/pkgs/by-name/cu/cubelify/package.nix
@@ -6,11 +6,11 @@
 }:
 appimageTools.wrapType2 (finalAttrs: {
   pname = "cubelify";
-  version = "1.25.14";
+  version = "1.25.15";
 
   src = fetchurl {
     url = "https://storage.cubelify.com/overlay/v1/Cubelify%20Overlay-${finalAttrs.version}.AppImage";
-    hash = "sha512-R2J1u+XAeOwNe6lzsntXzIU0wk7UEXa4QBncpMnc3qgp/uYzaV+rBbk5+NyL+GBjLEVPkUDoMjoL2K2iCZpdYw==";
+    hash = "sha512-Xe4OOXfsP+pnVRLcB+RQLg+rwhKsXr08pXr2+b/yzWL8bbUEfo8Ow5CwLRoRIudFJB3CBCnt/W9E3SkquqLUBg==";
   };
 
   nativeBuildInputs = [ makeWrapper ];
