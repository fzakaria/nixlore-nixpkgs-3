From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.keras: 3.16.0 -> 3.16.0.dev0
Date: Sat, 26 Dec 2026 10:02:14 +0000
Message-ID: <607578.patch.6aef8fd517bd@nixpkgs.nixlore.dev>
In-Reply-To: <607578@nixpkgs.nixlore.dev>
References: <607578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607578/commits/6aef8fd517bd4cd9fa6d8b7ab2758c3b09c0388a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226100214.faXNvJM_qQQ7OoaITYR05cYBOh5MZZk80EBVk7DJtq0@z>

---
 pkgs/development/python-modules/keras/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/keras/default.nix b/pkgs/development/python-modules/keras/default.nix
index 1072a65e0f1e..5b6531c8749e 100644
--- a/pkgs/development/python-modules/keras/default.nix
+++ b/pkgs/development/python-modules/keras/default.nix
@@ -39,14 +39,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "keras";
-  version = "3.16.0";
+  version = "3.16.0.dev0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "keras-team";
     repo = "keras";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-63coSP3vDiqqhKabsgpA1BkiyApVulqUuouRwkRj0ew=";
+    hash = "sha256-Psgi+JM1/PWtBn9xIzklr53xhXEPf+XZF/2O2qGYR8A=";
   };
 
   build-system = [
