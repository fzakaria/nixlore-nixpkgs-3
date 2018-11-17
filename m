From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] Apply suggestions from code review
Date: Sat, 17 Nov 2018 16:43:55 +0000
Message-ID: <50513.patch.b3525cd2105a@nixpkgs.nixlore.dev>
In-Reply-To: <50513@nixpkgs.nixlore.dev>
References: <50513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50513/commits/b3525cd2105a5e14a55b92005129eb0342c334f1
X-GitHub-Login: chessai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: chessai <chessai@users.noreply.github.com>
---
 pkgs/tools/networking/openconnect_pa/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/openconnect_pa/default.nix b/pkgs/tools/networking/openconnect_pa/default.nix
index 5bb1f09374f3..2070af11e88f 100644
--- a/pkgs/tools/networking/openconnect_pa/default.nix
+++ b/pkgs/tools/networking/openconnect_pa/default.nix
@@ -36,7 +36,7 @@ in stdenv.mkDerivation {
     description = "OpenConnect client extended to support Palo Alto Networks' GlobalProtect VPN";
     homepage = https://github.com/dlenski/openconnect/;
     license = licenses.lgpl21;
-    maintainers = with stdenv.lib.maintainers; [ chessai ];
-    platforms = stdenv.lib.platforms.linux;
+    maintainers = with maintainers; [ chessai ];
+    platforms = platforms.linux;
   };
 }
