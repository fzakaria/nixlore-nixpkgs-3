From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.bottleneck: 1.6.0 -> 1.6.1
Date: Thu, 31 Dec 2026 15:08:43 +0000
Message-ID: <609860.patch.e02736922d93@nixpkgs.nixlore.dev>
In-Reply-To: <609860@nixpkgs.nixlore.dev>
References: <609860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609860/commits/e02736922d93edeb1f23eb0f3a21320de72e988b
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/pydata/bottleneck/blob/v1.6.1/RELEASE.rst
diff: https://github.com/pydata/bottleneck/compare/v1.6.0...v1.6.1
---
 pkgs/development/python-modules/bottleneck/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bottleneck/default.nix b/pkgs/development/python-modules/bottleneck/default.nix
index 850943939298..6092dfa00a9a 100644
--- a/pkgs/development/python-modules/bottleneck/default.nix
+++ b/pkgs/development/python-modules/bottleneck/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "bottleneck";
-  version = "1.6.0";
+  version = "1.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pydata";
     repo = "bottleneck";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tQ/u7oEcE92P2OoLFPNgc/YwLb/1rN9jbPgMwONkeLY=";
+    hash = "sha256-vHZd1mzHfCC8UOgcU4VCPwQ3dIwDrvUMbfypo509JDE=";
   };
 
   build-system = [
