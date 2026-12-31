From: "Craig Watt" <87949406+CraigWatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Update pkgs/by-name/dv/dvdnavtex/package.nix
Date: Thu, 31 Dec 2026 20:10:04 +0000
Message-ID: <609935.patch.8ebe283e19f3@nixpkgs.nixlore.dev>
In-Reply-To: <609935@nixpkgs.nixlore.dev>
References: <609935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609935/commits/8ebe283e19f3fb1f616fb8df884c64063ea50d1d
X-GitHub-Login: CraigWatt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Guelakais <koroyeldiores@gmail.com>
---
 pkgs/by-name/dv/dvdnavtex/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/dv/dvdnavtex/package.nix b/pkgs/by-name/dv/dvdnavtex/package.nix
index 5861ccda7a5a..3d8211251348 100644
--- a/pkgs/by-name/dv/dvdnavtex/package.nix
+++ b/pkgs/by-name/dv/dvdnavtex/package.nix
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/CraigWatt/dvdnavtex";
     changelog = "https://github.com/CraigWatt/dvdnavtex/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.gpl2Plus;
-    maintainers = [ lib.maintainers.CraigWatt ];
+    maintainers = with lib.maintainers; [ CraigWatt ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     mainProgram = "dvdnavtex";
   };
