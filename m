From: "Stanislas" <angristan@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Add minecraft-server_1_14
Date: Fri, 26 Apr 2019 12:03:27 +0000
Message-ID: <60264.patch.7a26cfff4a9c@nixpkgs.nixlore.dev>
In-Reply-To: <60264@nixpkgs.nixlore.dev>
References: <60264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60264/commits/7a26cfff4a9ccdfaf32a19888b30e07597814c58
X-GitHub-Login: angristan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/minecraft-server/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/games/minecraft-server/default.nix b/pkgs/games/minecraft-server/default.nix
index c2f20f53e9a8..e14cfbb07c37 100644
--- a/pkgs/games/minecraft-server/default.nix
+++ b/pkgs/games/minecraft-server/default.nix
@@ -36,6 +36,12 @@ let
     });
 
 in {
+  minecraft-server_1_14 = common {
+    version = "1.14";
+    url    = "https://launcher.mojang.com/v1/objects/f1a0073671057f01aa843443fef34330281333ce/server.jar";
+    sha256 = "671e3d334dd601c520bf1aeb96e49038145172bef16bc6c418e969fd8bf8ff6c";
+  };
+
   minecraft-server_1_13_2 = common {
     version = "1.13.2";
     url    = "https://launcher.mojang.com/v1/objects/3737db93722a9e39eeada7c27e7aca28b144ffa7/server.jar";
