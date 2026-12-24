From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] font-smc-meera: shorten description
Date: Thu, 24 Dec 2026 13:49:28 +0000
Message-ID: <606923.patch.a2c3af23ee80@nixpkgs.nixlore.dev>
In-Reply-To: <606923@nixpkgs.nixlore.dev>
References: <606923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606923/commits/a2c3af23ee801bd8c721a9744c78a45db3ab9ef0
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224134928.Id3zMthO3NZ7iwjY5_LmyE8CkDUluk5YMUoDxsVEIas@z>

---
 pkgs/by-name/fo/font-smc-meera/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fo/font-smc-meera/package.nix b/pkgs/by-name/fo/font-smc-meera/package.nix
index 766ed69010f5..b6133ff142cb 100644
--- a/pkgs/by-name/fo/font-smc-meera/package.nix
+++ b/pkgs/by-name/fo/font-smc-meera/package.nix
@@ -23,7 +23,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ installFonts ];
 
   meta = {
-    description = "Meera font is a Malayalam font designed by Hussain K H and maintained by Swathanthra Malayalam Computing project. This is a comprehensive Malayalam font with 1000+ glyphs for all common Malayalam ligatures. Maintained by SMC";
+    description = "Comprehensive Malayalam font with 1000+ glyphs for all common Malayalam ligatures";
     homepage = "https://smc.org.in/fonts/meera";
     license = lib.licenses.ofl;
     platforms = lib.platforms.all;
