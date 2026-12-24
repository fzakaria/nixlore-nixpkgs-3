From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] font-smc-manjari: shorten description
Date: Thu, 24 Dec 2026 13:46:20 +0000
Message-ID: <606921.patch.d503572cf20b@nixpkgs.nixlore.dev>
In-Reply-To: <606921@nixpkgs.nixlore.dev>
References: <606921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606921/commits/d503572cf20b6681d7a9667b04e84fce501df7f1
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/font-smc-manjari/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fo/font-smc-manjari/package.nix b/pkgs/by-name/fo/font-smc-manjari/package.nix
index e4f63e00d053..70f56c85f48d 100644
--- a/pkgs/by-name/fo/font-smc-manjari/package.nix
+++ b/pkgs/by-name/fo/font-smc-manjari/package.nix
@@ -23,7 +23,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ installFonts ];
 
   meta = {
-    description = "This is a multipurpose font suitable for body and titles. This font is available in regular, bold, thin style variants. The glyph shapes follow a spiral theme, true to the beautiful curves of Malayalam. The font has comprehensive glyph set including all widely used ligatures. Designed by Santhosh Thottingal. Maintained by SMC";
+    description = "Multipurpose font for body and titles, following a spiral theme and curves of Malayalam";
     homepage = "https://smc.org.in/fonts/manjari";
     license = lib.licenses.ofl;
     platforms = lib.platforms.all;
