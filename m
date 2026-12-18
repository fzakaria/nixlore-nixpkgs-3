From: "VuiMuich" <vuimuich@quantentunnel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] tlrender: add vuimuich to maintainers
Date: Fri, 18 Dec 2026 12:16:22 +0000
Message-ID: <604187.patch.796761f46ef8@nixpkgs.nixlore.dev>
In-Reply-To: <604187@nixpkgs.nixlore.dev>
References: <604187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604187/commits/796761f46ef8638593212cdc9beb2d82a741321f
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tl/tlrender/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/tl/tlrender/package.nix b/pkgs/by-name/tl/tlrender/package.nix
index 28b3fd0aa255..4448fa30796d 100644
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
