From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nvidia-ml-py: 13.615.71 -> 13.620.70
Date: Wed, 16 Dec 2026 00:07:02 +0000
Message-ID: <603005.patch.e853980cc6b5@nixpkgs.nixlore.dev>
In-Reply-To: <603005@nixpkgs.nixlore.dev>
References: <603005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603005/commits/e853980cc6b5b5a57f4fa8b9e8c7c211f8a10486
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nvidia-ml-py/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nvidia-ml-py/default.nix b/pkgs/development/python-modules/nvidia-ml-py/default.nix
index 29f5d399fcdf..62f57a67eeb6 100644
--- a/pkgs/development/python-modules/nvidia-ml-py/default.nix
+++ b/pkgs/development/python-modules/nvidia-ml-py/default.nix
@@ -11,13 +11,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "nvidia-ml-py";
-  version = "13.615.71";
+  version = "13.620.70";
   pyproject = true;
 
   src = fetchPypi {
     pname = "nvidia_ml_py";
     inherit (finalAttrs) version;
-    hash = "sha256-vr5OSPUbHcdQKMCBXLe/oUoxpbuAvnDJ2YDGA2lT/D0=";
+    hash = "sha256-R77Gc97ZOb4CoBnaRND74kGvLyV2eefb4VtWn7FUf/s=";
   };
 
   patches = [
