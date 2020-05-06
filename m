From: "Sohalt" <sohalt@sohalt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Quote URL per RFC 45, use SSL
Date: Wed, 06 May 2020 00:58:34 +0000
Message-ID: <87034.patch.aa1e4e1ea597@nixpkgs.nixlore.dev>
In-Reply-To: <87034@nixpkgs.nixlore.dev>
References: <87034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87034/commits/aa1e4e1ea59750fb12eac896d1335956b0563d47
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ryan Mulligan <ryan@ryantm.com>
---
 pkgs/games/mari0/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/mari0/default.nix b/pkgs/games/mari0/default.nix
index 91e89af9c73c..9c443b09dc7f 100644
--- a/pkgs/games/mari0/default.nix
+++ b/pkgs/games/mari0/default.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation {
     description = "Crossover between Super Mario Bros. and Portal";
     platforms = platforms.linux;
     license = licenses.mit;
-    downloadPage = http://stabyourself.net/mari0/;
+    downloadPage = "https://stabyourself.net/mari0/";
   };
 
 }
