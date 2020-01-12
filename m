From: "MicrosoftTakeover" <49256525+MicrosoftTakeover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minetest 5.0.1 -> 5.1.0
Date: Sun, 12 Jan 2020 10:00:49 +0000
Message-ID: <77547.patch.3c85582be234@nixpkgs.nixlore.dev>
In-Reply-To: <77547@nixpkgs.nixlore.dev>
References: <77547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77547/commits/3c85582be234cd752ebe46cd0d7a53532cfdddcd
X-GitHub-Login: scaredmushroom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8479d2b54d7a0c3c0da3030e846355b3bec4c493)
---
 pkgs/games/minetest/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/minetest/default.nix b/pkgs/games/minetest/default.nix
index 52a911655373..0f457cc688ba 100644
--- a/pkgs/games/minetest/default.nix
+++ b/pkgs/games/minetest/default.nix
@@ -73,9 +73,9 @@ let
   };
 
   v5 = {
-    version = "5.0.1";
-    sha256 = "11i8fqjpdggqfdlx440k5758zy0nbf9phxan9r63mavc7mph88ay";
-    dataSha256 = "1hw3n7qqpasq6bivxhq01kr0d58w0gp46s0baxixp1fakd79p8a7";
+    version = "5.1.0";
+    sha256 = "184n9gxfa7yr0j85z2x736maaymsnppd5jzm326wlqri3c0qqy3z";
+    dataSha256 = "1r9fxz2j24q74a9injvbxbf2xk67fzabv616i676zw2cvgv9hn39";
   };
 
 in {
