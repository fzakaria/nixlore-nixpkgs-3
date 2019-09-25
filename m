From: "Evils" <evils.devils@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] update cfg to match section change
Date: Wed, 25 Sep 2019 03:09:18 +0000
Message-ID: <69398.patch.30f8bc974ce1@nixpkgs.nixlore.dev>
In-Reply-To: <69398@nixpkgs.nixlore.dev>
References: <69398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69398/commits/30f8bc974ce16f357f7f9d65ce4acd3b3cc8ae42
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/fancontrol.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/hardware/fancontrol.nix b/nixos/modules/services/hardware/fancontrol.nix
index 79de0788cace..1376f7eaebd6 100644
--- a/nixos/modules/services/hardware/fancontrol.nix
+++ b/nixos/modules/services/hardware/fancontrol.nix
@@ -3,7 +3,7 @@
 with lib;
 
 let
-  cfg = config.services.fancontrol;
+  cfg = config.hardware.fancontrol;
 
 in {
 
