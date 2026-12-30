From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pikepdf: 10.19.0 -> 10.20.0
Date: Wed, 30 Dec 2026 06:09:56 +0000
Message-ID: <609305.patch.ff94341c5091@nixpkgs.nixlore.dev>
In-Reply-To: <609305@nixpkgs.nixlore.dev>
References: <609305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609305/commits/ff94341c50915daae1c754593817418703194938
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pikepdf/pikepdf/compare/v10.19.0...v10.20.0

Changelog: https://github.com/pikepdf/pikepdf/blob/v10.20.0/docs/releasenotes/version10.md
---
 pkgs/development/python-modules/pikepdf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pikepdf/default.nix b/pkgs/development/python-modules/pikepdf/default.nix
index ca7bd1f13309..1ee8613a3699 100644
--- a/pkgs/development/python-modules/pikepdf/default.nix
+++ b/pkgs/development/python-modules/pikepdf/default.nix
@@ -26,14 +26,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pikepdf";
-  version = "10.19.0";
+  version = "10.20.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pikepdf";
     repo = "pikepdf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UbCiY60M+py4vF+CgEKkLNBpU5EcTX1lgr0vhXni+Ws=";
+    hash = "sha256-ESQyBbQdE61Xm6IIwhpTB8ltDtyCoA/9KLR7DVKeCrM=";
   };
 
   patches = [
