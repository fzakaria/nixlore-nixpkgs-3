From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyvista-validation: 0.2.2 -> 0.7.0
Date: Tue, 13 Oct 2026 01:19:59 +0000
Message-ID: <573434.patch.9b10db777195@nixpkgs.nixlore.dev>
In-Reply-To: <573434@nixpkgs.nixlore.dev>
References: <573434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573434/commits/9b10db77719577e17e415927ab44e67f5fbcd2ed
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/pyvista-validation/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyvista-validation/default.nix b/pkgs/development/python-modules/pyvista-validation/default.nix
index c8fcee83cbf4..702cbd3be4e8 100644
--- a/pkgs/development/python-modules/pyvista-validation/default.nix
+++ b/pkgs/development/python-modules/pyvista-validation/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyvista-validation";
-  version = "0.2.2";
+  version = "0.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pyvista";
     repo = "pyvista-validation";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LuY3AYWmsETjItFdgKcK6nRm5GYlqWbrznxYO+EaUYY=";
+    hash = "sha256-HAjg+zQaUwxUnQHs3L/OhqCt2zm/Ruwo4qC2D0thl2E=";
   };
 
   build-system = [
