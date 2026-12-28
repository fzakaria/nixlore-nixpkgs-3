From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] python3Packages.smartthings-local: 0.1.27 -> 0.1.30
Date: Mon, 28 Dec 2026 00:55:22 +0000
Message-ID: <608285.patch.8af84b815ec2@nixpkgs.nixlore.dev>
In-Reply-To: <608285@nixpkgs.nixlore.dev>
References: <608285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608285/commits/8af84b815ec2110e94d1462c6fff72a67a9839bf
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/QuiteYellow/SmartThings-Local/releases/tag/v0.1.28
https://github.com/QuiteYellow/SmartThings-Local/releases/tag/v0.1.29
https://github.com/QuiteYellow/SmartThings-Local/releases/tag/v0.1.30

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/development/python-modules/smartthings-local/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/smartthings-local/default.nix b/pkgs/development/python-modules/smartthings-local/default.nix
index f3d15de89c69..b314fd8ba6c8 100644
--- a/pkgs/development/python-modules/smartthings-local/default.nix
+++ b/pkgs/development/python-modules/smartthings-local/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "smartthings-local";
-  version = "0.1.27";
+  version = "0.1.30";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "QuiteYellow";
     repo = "SmartThings-Local";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QeuRcPWSyWuDlj6NYHYjsGw7CD9vn2BZUmJ01JvxKyY=";
+    hash = "sha256-jhyZgjrje0mJHt0dAH7Rw+a1tT9XFHI9Dmi/kUAExMw=";
   };
 
   build-system = [
