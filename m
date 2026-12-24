From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] font-smc-rachana: shorten description
Date: Thu, 24 Dec 2026 13:51:27 +0000
Message-ID: <606925.patch.cad64b7f04c0@nixpkgs.nixlore.dev>
In-Reply-To: <606925@nixpkgs.nixlore.dev>
References: <606925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606925/commits/cad64b7f04c05a472fb38c2f43a7153f45c6d509
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/font-smc-rachana/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fo/font-smc-rachana/package.nix b/pkgs/by-name/fo/font-smc-rachana/package.nix
index d037b012bdbd..2e41384d0edb 100644
--- a/pkgs/by-name/fo/font-smc-rachana/package.nix
+++ b/pkgs/by-name/fo/font-smc-rachana/package.nix
@@ -23,7 +23,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ installFonts ];
 
   meta = {
-    description = "Rachana is one of the first traditional orthographic Malayalam unicode typefaces and is still widely used. Designed by K H Hussain. This is the last version maintained by SMC.";
+    description = "Rachana is one of the first traditional orthographic Malayalam unicode typefaces and is still widely used";
     homepage = "https://smc.org.in/fonts/rachana";
     license = lib.licenses.ofl;
     platforms = lib.platforms.all;
