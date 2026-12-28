From: "VuiMuich" <vuimuich@quantentunnel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] tlrender: add vuimuich to maintainers
Date: Mon, 28 Dec 2026 00:55:43 +0000
Message-ID: <608285.patch.2d3d4f21d59c@nixpkgs.nixlore.dev>
In-Reply-To: <608285@nixpkgs.nixlore.dev>
References: <608285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608285/commits/2d3d4f21d59caf6cb16a1174aecf1473cfa9e8d9
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tl/tlrender/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/tl/tlrender/package.nix b/pkgs/by-name/tl/tlrender/package.nix
index 01610dd7c6cb..2957a4aeabb3 100644
--- a/pkgs/by-name/tl/tlrender/package.nix
+++ b/pkgs/by-name/tl/tlrender/package.nix
@@ -130,7 +130,10 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "https://github.com/grizzlypeak3d/tlRender";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ yzx9 ];
+    maintainers = with lib.maintainers; [
+      yzx9
+      vuimuich
+    ];
     platforms = with lib.platforms; linux ++ darwin;
   };
 })
