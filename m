From: "Alexandre Peyroux" <alex@xn--wxa.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] grammalecte: fix typo
Date: Wed, 23 Aug 2017 15:15:26 +0000
Message-ID: <28510.patch.96b1120b13ab@nixpkgs.nixlore.dev>
In-Reply-To: <28510@nixpkgs.nixlore.dev>
References: <28510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28510/commits/96b1120b13ab15bd752e25f326bce784039cbf6d
X-GitHub-Login: apeyroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/grammalecte/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/grammalecte/default.nix b/pkgs/development/python-modules/grammalecte/default.nix
index 1eb6d52acc9a..a3de4d3f7bc1 100644
--- a/pkgs/development/python-modules/grammalecte/default.nix
+++ b/pkgs/development/python-modules/grammalecte/default.nix
@@ -30,7 +30,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Grammalecte is an open source grammar checker for the French language";
-    homepage = "https://dicollecte.org/grammalecte/";
+    homepage = https://dicollecte.org/grammalecte/;
     license = with lib.licenses; [ gpl3 ];
     maintainers = with lib.maintainers; [ apeyroux ];
   };
