From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] font-smc-chilanka: simplify description
Date: Wed, 23 Dec 2026 21:34:25 +0000
Message-ID: <606651.patch.466221d26375@nixpkgs.nixlore.dev>
In-Reply-To: <606651@nixpkgs.nixlore.dev>
References: <606651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606651/commits/466221d26375cbee828e79b0517e985b5097540b
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/font-smc-chilanka/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fo/font-smc-chilanka/package.nix b/pkgs/by-name/fo/font-smc-chilanka/package.nix
index 6b3e9ac66aa4..65875fc90e21 100644
--- a/pkgs/by-name/fo/font-smc-chilanka/package.nix
+++ b/pkgs/by-name/fo/font-smc-chilanka/package.nix
@@ -23,7 +23,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ installFonts ];
 
   meta = {
-    description = "Chilanka is a Malayalam handwriting style font designed by Santhosh Thottingal. It follows the common style one can see in everyday handwriting of Malayalam. It has a comprehensive Malayalam glyph set that contains most of the unique Malayalam conjuncts. Maintained by SMC";
+    description = "Chilanka is a Malayalam handwriting style font designed by Santhosh ThottingalC";
     homepage = "https://smc.org.in/fonts/chilanka";
     license = lib.licenses.ofl;
     platforms = lib.platforms.all;
