From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.matter-ble-proxy: 1.6.1 -> 1.6.2
Date: Thu, 24 Dec 2026 01:38:25 +0000
Message-ID: <606733.patch.23f689a7bb9b@nixpkgs.nixlore.dev>
In-Reply-To: <606733@nixpkgs.nixlore.dev>
References: <606733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606733/commits/23f689a7bb9b47530387774a16e9cdd564fc0b19
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/matter-ble-proxy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/matter-ble-proxy/default.nix b/pkgs/development/python-modules/matter-ble-proxy/default.nix
index 121068e25c10..433042f231af 100644
--- a/pkgs/development/python-modules/matter-ble-proxy/default.nix
+++ b/pkgs/development/python-modules/matter-ble-proxy/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "matter-ble-proxy";
-  version = "1.6.1";
+  version = "1.6.2";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -22,7 +22,7 @@ buildPythonPackage (finalAttrs: {
     owner = "matter-js";
     repo = "matterjs-server";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PUXWxsPzHoJryixXTUIHvKLjqZGc4lvRGyZl8c/TT5I=";
+    hash = "sha256-dghqiF6BiQvSphfTg2vU4MXzVJqcIzHlbZ7pg6H3MRY=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/python_ble_proxy";
