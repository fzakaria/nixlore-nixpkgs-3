From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.homematicip: 2.23.1 -> 2.24.0
Date: Wed, 16 Dec 2026 17:43:45 +0000
Message-ID: <603298.patch.0e2c72feab9b@nixpkgs.nixlore.dev>
In-Reply-To: <603298@nixpkgs.nixlore.dev>
References: <603298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603298/commits/0e2c72feab9b4582f8cbabc181fe0dc368833f9a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/homematicip/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/homematicip/default.nix b/pkgs/development/python-modules/homematicip/default.nix
index 3a1fcf246f00..dd2600d74f3b 100644
--- a/pkgs/development/python-modules/homematicip/default.nix
+++ b/pkgs/development/python-modules/homematicip/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "homematicip";
-  version = "2.23.1";
+  version = "2.24.0";
   pyproject = true;
 
   __darwinAllowLocalNetworking = true;
@@ -22,7 +22,7 @@ buildPythonPackage (finalAttrs: {
     owner = "hahn-th";
     repo = "homematicip-rest-api";
     tag = finalAttrs.version;
-    hash = "sha256-IYCsk5nZ0VTH9vRtOBA95/M+FhrMw98JQjTy5BQYhfE=";
+    hash = "sha256-qqlFjA0EVzZO8pIo9Z0fn0pAb8XU6xb6bmfuLqP2He4=";
   };
 
   build-system = [
