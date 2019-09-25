From: "Evils-Devils" <30512529+Evils-Devils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] Update nixos/modules/services/hardware/fancontrol.nix
Date: Wed, 25 Sep 2019 03:09:17 +0000
Message-ID: <69398.patch.6c19673fef1e@nixpkgs.nixlore.dev>
In-Reply-To: <69398@nixpkgs.nixlore.dev>
References: <69398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69398/commits/6c19673fef1e97d99fbad879e28a4272a597ea26
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: markuskowa <markus.kowalewski@gmail.com>
---
 nixos/modules/services/hardware/fancontrol.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/hardware/fancontrol.nix b/nixos/modules/services/hardware/fancontrol.nix
index bd4938ab5096..79de0788cace 100644
--- a/nixos/modules/services/hardware/fancontrol.nix
+++ b/nixos/modules/services/hardware/fancontrol.nix
@@ -7,7 +7,7 @@ let
 
 in {
 
-  options.services.fancontrol = {
+  options.hardware.fancontrol = {
     enable = mkOption {
       type = types.bool;
       default = false;
