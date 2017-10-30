From: "Markus Kohlhase" <mail@markus-kohlhase.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] luabitop: remove flosse from the list of maintainers
Date: Mon, 30 Oct 2017 22:01:33 +0000
Message-ID: <31006.patch.c84cb83e40b2@nixpkgs.nixlore.dev>
In-Reply-To: <31006@nixpkgs.nixlore.dev>
References: <31006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31006/commits/c84cb83e40b2bac6314d46389fc0478e334c9c2c
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/lua-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
index 9b1ec10855df..b53526288f99 100644
--- a/pkgs/top-level/lua-packages.nix
+++ b/pkgs/top-level/lua-packages.nix
@@ -72,7 +72,7 @@ let
       description = "C extension module for Lua which adds bitwise operations on numbers";
       homepage = "http://bitop.luajit.org";
       license = licenses.mit;
-      maintainers = with maintainers; [ flosse ];
+      maintainers = with maintainers; [ ];
     };
   };
 
