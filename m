From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pikepdf: 10.18.5 -> 10.19.0
Date: Fri, 25 Dec 2026 20:49:39 +0000
Message-ID: <607382.patch.5adf817ba52c@nixpkgs.nixlore.dev>
In-Reply-To: <607382@nixpkgs.nixlore.dev>
References: <607382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607382/commits/5adf817ba52c834545e91d32e7687f836c975375
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pikepdf/pikepdf/compare/v10.18.5...v10.19.0

Changelog: https://github.com/pikepdf/pikepdf/blob/v10.19.0/docs/releasenotes/version10.md
---
 pkgs/development/python-modules/pikepdf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pikepdf/default.nix b/pkgs/development/python-modules/pikepdf/default.nix
index db94de0ff9fd..ca7bd1f13309 100644
--- a/pkgs/development/python-modules/pikepdf/default.nix
+++ b/pkgs/development/python-modules/pikepdf/default.nix
@@ -26,14 +26,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pikepdf";
-  version = "10.18.5";
+  version = "10.19.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pikepdf";
     repo = "pikepdf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-defwSQATdbyiPV0HLHtF2sH9OIoffvLC9zf/NJKbNMc=";
+    hash = "sha256-UbCiY60M+py4vF+CgEKkLNBpU5EcTX1lgr0vhXni+Ws=";
   };
 
   patches = [
