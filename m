From: "James Baird" <james@pancake-labs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/19] Correct service config name for grafana2
Date: Thu, 25 Jun 2015 03:51:02 +0000
Message-ID: <8495.patch.50d5854992db@nixpkgs.nixlore.dev>
In-Reply-To: <8495@nixpkgs.nixlore.dev>
References: <8495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8495/commits/50d5854992dbe99e9712a84ff31b4e8567a7444c
X-GitHub-Login: severian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/grafana2.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/grafana2.nix b/nixos/modules/services/monitoring/grafana2.nix
index 7e2482e369d7..03fbcd27adfc 100644
--- a/nixos/modules/services/monitoring/grafana2.nix
+++ b/nixos/modules/services/monitoring/grafana2.nix
@@ -96,7 +96,7 @@ let
   '';
 
 in {
-  options.services.grafana = {
+  options.services.grafana2 = {
     enable = mkEnableOption "Whether to enable grafana.";
 
     protocol = mkOption {
