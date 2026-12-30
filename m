From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.xiaomi-ble: 1.25.0 -> 1.30.0
Date: Wed, 30 Dec 2026 06:49:51 +0000
Message-ID: <609322.patch.a4cd84a6dc10@nixpkgs.nixlore.dev>
In-Reply-To: <609322@nixpkgs.nixlore.dev>
References: <609322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609322/commits/a4cd84a6dc10b13d8c3a39fd3857224064414498
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xiaomi-ble/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/xiaomi-ble/default.nix b/pkgs/development/python-modules/xiaomi-ble/default.nix
index f880890add0d..3b4d726a2af3 100644
--- a/pkgs/development/python-modules/xiaomi-ble/default.nix
+++ b/pkgs/development/python-modules/xiaomi-ble/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "xiaomi-ble";
-  version = "1.25.0";
+  version = "1.30.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Bluetooth-Devices";
     repo = "xiaomi-ble";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PnyqLv6Gqrztt2lszS4RUleG62Nix8WCL1zPnfwhqIM=";
+    hash = "sha256-SChcda71JuVj6Gayr1NuLJ1qEe57Ws8SO2wg8mjCg20=";
   };
 
   build-system = [ poetry-core ];
