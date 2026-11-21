From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] font-smc-karumbi: shorten description
Date: Sat, 21 Nov 2026 12:31:39 +0000
Message-ID: <591265.patch.633efc8ab6e5@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/633efc8ab6e54695307e73b7cac922a0b0547bfd
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/font-smc-karumbi/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fo/font-smc-karumbi/package.nix b/pkgs/by-name/fo/font-smc-karumbi/package.nix
index 536b8f8263d9..898002f62aab 100644
--- a/pkgs/by-name/fo/font-smc-karumbi/package.nix
+++ b/pkgs/by-name/fo/font-smc-karumbi/package.nix
@@ -23,7 +23,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ installFonts ];
 
   meta = {
-    description = "The Karumbi opentype font is a Malayalam traditional script font designed by Kevin Siji. The characters are literally written directly into a computer by Kevin Siji using a tablet pen. Maintained by SMC";
+    description = "The Karumbi opentype font is a Malayalam traditional script font designed by Kevin Siji";
     homepage = "https://smc.org.in/fonts/karumbi";
     license = lib.licenses.ofl;
     platforms = lib.platforms.all;
