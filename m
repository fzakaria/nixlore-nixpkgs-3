From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.cyclopts: 5.7.5 -> 5.7.6
Date: Thu, 17 Dec 2026 08:36:08 +0000
Message-ID: <603584.patch.c41eb59e7b26@nixpkgs.nixlore.dev>
In-Reply-To: <603584@nixpkgs.nixlore.dev>
References: <603584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603584/commits/c41eb59e7b268b6911a159d17050b97e544f9150
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/BrianPugh/cyclopts/compare/v5.7.5...v5.7.6

Changelog: https://github.com/BrianPugh/cyclopts/releases/tag/v5.7.6
---
 pkgs/development/python-modules/cyclopts/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cyclopts/default.nix b/pkgs/development/python-modules/cyclopts/default.nix
index 1966c81cc0f1..9436490f39eb 100644
--- a/pkgs/development/python-modules/cyclopts/default.nix
+++ b/pkgs/development/python-modules/cyclopts/default.nix
@@ -28,14 +28,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cyclopts";
-  version = "5.7.5";
+  version = "5.7.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "BrianPugh";
     repo = "cyclopts";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-u9cDvD5/soRwyNpgnfWhw8qTk1W0keTTGm+fe+Le2Uc=";
+    hash = "sha256-JwBkHHge1c5HoftV1q/fKsyvvFWCCisnB2ZFufUHTtI=";
   };
 
   pythonRelaxDeps = [ "rich-rst" ];
