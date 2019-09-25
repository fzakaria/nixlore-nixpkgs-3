From: "Evils-Devils" <30512529+Evils-Devils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] Update nixos/modules/services/hardware/fancontrol.nix
Date: Wed, 25 Sep 2019 03:09:20 +0000
Message-ID: <69398.patch.5fe72ee446db@nixpkgs.nixlore.dev>
In-Reply-To: <69398@nixpkgs.nixlore.dev>
References: <69398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69398/commits/5fe72ee446dbaf08a14ae7172ee2e0fed2b3121b
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: markuskowa <markus.kowalewski@gmail.com>
---
 nixos/modules/services/hardware/fancontrol.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/hardware/fancontrol.nix b/nixos/modules/services/hardware/fancontrol.nix
index fe4ab1e4226e..30074f81aed2 100644
--- a/nixos/modules/services/hardware/fancontrol.nix
+++ b/nixos/modules/services/hardware/fancontrol.nix
@@ -8,7 +8,7 @@ let
 in {
 
   options.hardware.fancontrol = {
-    enable = mkEnableOption "Whether to enable fancontrol (requires a configuration file, see pwmconfig)";
+    enable = mkEnableOption "fancontrol (requires a configuration file, see pwmconfig)";
 
     configFile = mkOption {
       type = types.str;
