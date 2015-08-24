From: "Kosyrev Serge" <_deepfire@feelingofgreen.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] aurulent-sans: add myself as maintainer
Date: Mon, 24 Aug 2015 19:57:48 +0000
Message-ID: <9428.patch.85c5d83dfc63@nixpkgs.nixlore.dev>
In-Reply-To: <9428@nixpkgs.nixlore.dev>
References: <9428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9428/commits/85c5d83dfc63f2defe6285fd7ad89ca90aaa41b7
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/aurulent-sans/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/data/fonts/aurulent-sans/default.nix b/pkgs/data/fonts/aurulent-sans/default.nix
index d6b4829d7306..3685dbf356e9 100644
--- a/pkgs/data/fonts/aurulent-sans/default.nix
+++ b/pkgs/data/fonts/aurulent-sans/default.nix
@@ -17,6 +17,7 @@ stdenv.mkDerivation rec {
     description = "Aurulent Sans";
     longDescription = "Aurulent Sans is a humanist sans serif intended to be used as an interface font.";
     homepage = http://delubrum.org/;
+    maintainers = with stdenv.lib.maintainers; [ deepfire ];
     license = stdenv.lib.licenses.ofl;
     platforms = stdenv.lib.platforms.all;
   };
