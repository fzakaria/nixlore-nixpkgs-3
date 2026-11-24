From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.smartthings-local: 0.1.24 -> 0.1.27
Date: Tue, 24 Nov 2026 22:48:21 +0000
Message-ID: <592722.patch.bd45fd7952dc@nixpkgs.nixlore.dev>
In-Reply-To: <592722@nixpkgs.nixlore.dev>
References: <592722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592722/commits/bd45fd7952dc95d8db0c3147502dab8c7b6715a1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/smartthings-local/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/smartthings-local/default.nix b/pkgs/development/python-modules/smartthings-local/default.nix
index 652226d7d116..f3d15de89c69 100644
--- a/pkgs/development/python-modules/smartthings-local/default.nix
+++ b/pkgs/development/python-modules/smartthings-local/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "smartthings-local";
-  version = "0.1.24";
+  version = "0.1.27";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "QuiteYellow";
     repo = "SmartThings-Local";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YXQeNZDntIZQXs6yII1NNhDe7PCpvNlJzvLr/UA0SL0=";
+    hash = "sha256-QeuRcPWSyWuDlj6NYHYjsGw7CD9vn2BZUmJ01JvxKyY=";
   };
 
   build-system = [
