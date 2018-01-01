From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] moon-buggy: Updates homepage URL.
Date: Mon, 01 Jan 2018 04:12:38 +0000
Message-ID: <33263.patch.4be872c85145@nixpkgs.nixlore.dev>
In-Reply-To: <33263@nixpkgs.nixlore.dev>
References: <33263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33263/commits/4be872c851451137ca4959e793004618aea46071
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit automatically fixes the following problem:

> Homepage link "http://www.seehuhn.de/pages/moon-buggy" is a permanent redirect
> to "https://www.seehuhn.de/pages/moon-buggy" and should be updated

(Commit automatically made using repology-autofixer)
---
 pkgs/games/moon-buggy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/moon-buggy/default.nix b/pkgs/games/moon-buggy/default.nix
index 8ea8dfccb166..d0c07b71e2ea 100644
--- a/pkgs/games/moon-buggy/default.nix
+++ b/pkgs/games/moon-buggy/default.nix
@@ -19,6 +19,6 @@ stdenv.mkDerivation rec {
     license = stdenv.lib.licenses.gpl2;
     maintainers = [stdenv.lib.maintainers.rybern];
     platforms = stdenv.lib.platforms.linux;
-    homepage = http://www.seehuhn.de/pages/moon-buggy;
+    homepage = https://www.seehuhn.de/pages/moon-buggy;
   };
 }
