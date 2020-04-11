From: "Richard Marko" <srk@48.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] spring: add sorki to maintainers
Date: Sat, 11 Apr 2020 12:30:19 +0000
Message-ID: <84990.patch.9b8ee09a7c7d@nixpkgs.nixlore.dev>
In-Reply-To: <84990@nixpkgs.nixlore.dev>
References: <84990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84990/commits/9b8ee09a7c7dbd1f6b125377f7ebe07b1e236ac3
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/spring/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/spring/default.nix b/pkgs/games/spring/default.nix
index 93464cf17e85..f1b0108a7848 100644
--- a/pkgs/games/spring/default.nix
+++ b/pkgs/games/spring/default.nix
@@ -59,7 +59,7 @@ stdenv.mkDerivation rec {
     homepage = https://springrts.com/;
     description = "A powerful real-time strategy (RTS) game engine";
     license = licenses.gpl2;
-    maintainers = [ maintainers.phreedom maintainers.qknight maintainers.domenkozar ];
+    maintainers = [ maintainers.phreedom maintainers.qknight maintainers.domenkozar maintainers.sorki ];
     platforms = platforms.linux;
   };
 }
