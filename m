From: "Loong" <git@loongw.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] maa-assistant-arknights: add wangl-cc as maintainer
Date: Sun, 18 Oct 2026 21:40:23 +0000
Message-ID: <575756.patch.178ff43a00fd@nixpkgs.nixlore.dev>
In-Reply-To: <575756@nixpkgs.nixlore.dev>
References: <575756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575756/commits/178ff43a00fd06b03129b3196ae3084570e8cb8b
X-GitHub-Login: wangl-cc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261018214023.mrZJ01l_G_Ucv0wKsirtrsM-s3jlMhSE8ONwOsQcN28@z>

---
 pkgs/by-name/ma/maa-assistant-arknights/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/maa-assistant-arknights/package.nix b/pkgs/by-name/ma/maa-assistant-arknights/package.nix
index d909ebb2d1a3..a431d644248c 100644
--- a/pkgs/by-name/ma/maa-assistant-arknights/package.nix
+++ b/pkgs/by-name/ma/maa-assistant-arknights/package.nix
@@ -108,7 +108,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Arknights assistant";
     homepage = "https://github.com/MaaAssistantArknights/MaaAssistantArknights";
     license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [ Cryolitia ];
+    maintainers = with lib.maintainers; [
+      Cryolitia
+      wangl-cc
+    ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })
