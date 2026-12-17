From: =?utf-8?q?Th=C3=A9o_Barnouin?= <theo.barnouin@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] raw2ometiff: add maintainter
Date: Thu, 17 Dec 2026 08:16:47 +0000
Message-ID: <603569.patch.ff3c97b900eb@nixpkgs.nixlore.dev>
In-Reply-To: <603569@nixpkgs.nixlore.dev>
References: <603569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603569/commits/ff3c97b900eb28f083aed7b00062e4c794624b50
X-GitHub-Login: technics3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217081647.GIlS4c5S0lqLuoAVyRQf2tN5yoD9asoV0FgwOO_o2DQ@z>

---
 pkgs/by-name/ra/raw2ometiff/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ra/raw2ometiff/package.nix b/pkgs/by-name/ra/raw2ometiff/package.nix
index 579502181b01..5b02fe094502 100644
--- a/pkgs/by-name/ra/raw2ometiff/package.nix
+++ b/pkgs/by-name/ra/raw2ometiff/package.nix
@@ -46,6 +46,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = licenses.gpl2;
     platforms = platforms.all;
     sourceProvenance = with sourceTypes; [ binaryBytecode ];
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ technics3 ];
   };
 })
