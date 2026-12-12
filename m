From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] python3Packages.quart-trio: 0.12.0 -> 0.13.0
Date: Sat, 12 Dec 2026 15:20:44 +0000
Message-ID: <601400.patch.269a0368cac4@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/269a0368cac49aaabed5ea7830f458cbfd5840b3
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212152044.M4x06rY1Fd8gN4s5TSujnnd5hYNEBa-Kea1RcwiKT_k@z>

Diff: https://github.com/pgjones/quart-trio/compare/0.12.0...0.13.0

Changelog: https://github.com/pgjones/quart-trio/blob/0.13.0/CHANGELOG.rst
---
 pkgs/development/python-modules/quart-trio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/quart-trio/default.nix b/pkgs/development/python-modules/quart-trio/default.nix
index 584249b8d107..332f7a5572b9 100644
--- a/pkgs/development/python-modules/quart-trio/default.nix
+++ b/pkgs/development/python-modules/quart-trio/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage rec {
   pname = "quart-trio";
-  version = "0.12.0";
+  version = "0.13.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pgjones";
     repo = "quart-trio";
     tag = version;
-    hash = "sha256-n41XATex20iw3ZYxud/5cTdx+F6tTQQJmP91TIw2xJo=";
+    hash = "sha256-+nK1Ba+aRMlFsniMu0ZaR4pFD6DquMNEAWpXsV/etAY=";
   };
 
   build-system = [
