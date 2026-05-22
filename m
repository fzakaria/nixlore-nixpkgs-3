From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] sglglot: 28.9.0 -> 30.8.0
Date: Fri, 22 May 2026 08:43:08 +0000
Message-ID: <522957.patch.32e604b3ad82@nixpkgs.nixlore.dev>
In-Reply-To: <522957@nixpkgs.nixlore.dev>
References: <522957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522957/commits/32e604b3ad8216b9fe6ca281abb1e75dc0828a5a
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260522084308.QY8ii8Y6DMJ7ZCopN_Idhhul7e1MCLOBUt_HjrFEZwA@z>

Changelog: https://github.com/tobymao/sqlglot/blob/main/CHANGELOG.md
Diff: https://github.com/tobymao/sqlglot/compare/v28.9.0...v30.8.0

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/development/python-modules/sqlglot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sqlglot/default.nix b/pkgs/development/python-modules/sqlglot/default.nix
index 9c1e78387ffc..8242959a51a2 100644
--- a/pkgs/development/python-modules/sqlglot/default.nix
+++ b/pkgs/development/python-modules/sqlglot/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage rec {
   pname = "sqlglot";
-  version = "28.9.0";
+  version = "30.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     repo = "sqlglot";
     owner = "tobymao";
     tag = "v${version}";
-    hash = "sha256-2AmHKGAoDF8w9k8VN9d25Js3UiSh8YNqdGRHN7VqRpw=";
+    hash = "sha256-N5eUcaJHRINbOyF23f3wfGTcSzpJ7/gcMtFFbhPRkcE=";
   };
 
   build-system = [
