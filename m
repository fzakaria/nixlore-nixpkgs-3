From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lunar-client: 3.8.4 -> 3.8.8
Date: Wed, 16 Dec 2026 04:58:49 +0000
Message-ID: <603057.patch.229ec6574ddf@nixpkgs.nixlore.dev>
In-Reply-To: <603057@nixpkgs.nixlore.dev>
References: <603057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603057/commits/229ec6574ddf2962c4feb741cb09add3da995433
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lunar-client/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lu/lunar-client/package.nix b/pkgs/by-name/lu/lunar-client/package.nix
index 849b1b90234e..8b7585ddfd21 100644
--- a/pkgs/by-name/lu/lunar-client/package.nix
+++ b/pkgs/by-name/lu/lunar-client/package.nix
@@ -7,11 +7,11 @@
 
 appimageTools.wrapType2 (finalAttrs: {
   pname = "lunarclient";
-  version = "3.8.4";
+  version = "3.8.8";
 
   src = fetchurl {
-    url = "https://launcher-releases.lunarclientprod.com/master/6e18b5a4f4ebbd4c7ecff572f1700cedce1f248bcb157adce5ec49be9e081a23/Lunar%20Client-3.8.4-ow.AppImage";
-    hash = "sha512-x44sy/NyuWfL8/HAgY5D1u1BTuK12Yga6m76kJ7kz6z2C2oJPAJWsfRa0eZ0CCMBsl3jJl1Ly5gaUl28Y994KA==";
+    url = "https://launcher-releases.lunarclientprod.com/master/6e18b5a4f4ebbd4c7ecff572f1700cedce1f248bcb157adce5ec49be9e081a23/Lunar%20Client-3.8.8-ow.AppImage";
+    hash = "sha512-oTPg9GzldinZS+LZaV4a2v7jvULvFoFI5k0e9s88SPnfzkids/VMTlqQPn13RTCvFrfTEKt9Lq6t5psk00W6WA==";
   };
 
   nativeBuildInputs = [ makeWrapper ];
