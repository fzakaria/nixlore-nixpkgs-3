From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.smartthings-local: 0.1.24 -> 0.1.27
Date: Wed, 16 Dec 2026 11:21:33 +0000
Message-ID: <603156.patch.2d3d0c8d1b7c@nixpkgs.nixlore.dev>
In-Reply-To: <603156@nixpkgs.nixlore.dev>
References: <603156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603156/commits/2d3d0c8d1b7c2724111e86be99a27cce40119425
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit b7ad13343d57cc3292ac015ae1b07f978b918c4d)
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
