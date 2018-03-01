From: "Colin Wallace" <colin@mooooo.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] krita: fix typo in description
Date: Thu, 01 Mar 2018 06:41:07 +0000
Message-ID: <36153.patch.4aa49af9e757@nixpkgs.nixlore.dev>
In-Reply-To: <36153@nixpkgs.nixlore.dev>
References: <36153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36153/commits/4aa49af9e757328eb4330e4f3b570e6a1b76dd3a
X-GitHub-Login: Wallacoloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/krita/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/krita/default.nix b/pkgs/applications/graphics/krita/default.nix
index 791cd7be2d09..1f7e779e88ab 100644
--- a/pkgs/applications/graphics/krita/default.nix
+++ b/pkgs/applications/graphics/krita/default.nix
@@ -29,7 +29,7 @@ mkDerivation rec {
   NIX_CFLAGS_COMPILE = [ "-I${ilmbase.dev}/include/OpenEXR" ];
 
   meta = with lib; {
-    description = "A free an open source painting application";
+    description = "A free and open source painting application";
     homepage = https://krita.org/;
     maintainers = with maintainers; [ abbradar ];
     platforms = platforms.linux;
