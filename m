From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fenics-basix: 0.11.0 -> 0.12.0
Date: Mon, 21 Dec 2026 12:45:41 +0000
Message-ID: <605506.patch.048d77c27965@nixpkgs.nixlore.dev>
In-Reply-To: <605506@nixpkgs.nixlore.dev>
References: <605506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605506/commits/048d77c279655f871c2cae2e380ad30664819a03
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fenics-basix/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fenics-basix/default.nix b/pkgs/development/python-modules/fenics-basix/default.nix
index a3c8265abcf0..c4249fb7c782 100644
--- a/pkgs/development/python-modules/fenics-basix/default.nix
+++ b/pkgs/development/python-modules/fenics-basix/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fenics-basix";
-  version = "0.11.0";
+  version = "0.12.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fenics";
     repo = "basix";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MBrK7O3iQ0XFONebbAFXBom9i985EyTAXrOlSMiIpk8=";
+    hash = "sha256-Fu3XyoUllNIhI1ppgWgtyAk1k3JHYfxYOryjs9Xg6eg=";
   };
 
   dontUseCmakeConfigure = true;
