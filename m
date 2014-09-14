From: "lostdj" <lostdj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] UE4Demos: fix license.
Date: Sun, 14 Sep 2014 18:03:37 +0000
Message-ID: <4082.patch.edf57b61c69d@nixpkgs.nixlore.dev>
In-Reply-To: <4082@nixpkgs.nixlore.dev>
References: <4082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4082/commits/edf57b61c69dcac5e16f5dc81d54422bdbf884ac
X-GitHub-Login: lostdj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/ue4demos/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/ue4demos/default.nix b/pkgs/games/ue4demos/default.nix
index c7439a9269fc..3a1e8161759e 100644
--- a/pkgs/games/ue4demos/default.nix
+++ b/pkgs/games/ue4demos/default.nix
@@ -48,7 +48,7 @@ let
         description = "Unreal Engine 4 Linux demos";
         homepage = https://wiki.unrealengine.com/Linux_Demos;
         platforms = stdenv.lib.platforms.linux;
-        #license = stdenv.lib.licenses.unfree-redistributable;
+        license = stdenv.lib.licenses.unfree;
       };
     };
 
