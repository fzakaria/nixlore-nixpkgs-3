From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qtpass: add myself as maintainer
Date: Sat, 26 Dec 2026 16:45:45 +0000
Message-ID: <607696.patch.db70db86dc07@nixpkgs.nixlore.dev>
In-Reply-To: <607696@nixpkgs.nixlore.dev>
References: <607696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607696/commits/db70db86dc0776ba7dbdd665dd2d238e53840705
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qt/qtpass/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/qt/qtpass/package.nix b/pkgs/by-name/qt/qtpass/package.nix
index a782ba848915..ebfadee63faa 100644
--- a/pkgs/by-name/qt/qtpass/package.nix
+++ b/pkgs/by-name/qt/qtpass/package.nix
@@ -85,5 +85,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://qtpass.org";
     license = lib.licenses.gpl3;
     platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ polyfloyd ];
   };
 })
