From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-gitlab: 8.5.0 -> 9.1.0
Date: Sun, 02 Aug 2026 00:27:01 +0000
Message-ID: <548273.patch.ac2af6b9c346@nixpkgs.nixlore.dev>
In-Reply-To: <548273@nixpkgs.nixlore.dev>
References: <548273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548273/commits/ac2af6b9c3468bc256e1ad3d006dba3254c249b9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-gitlab/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-gitlab/default.nix b/pkgs/development/python-modules/python-gitlab/default.nix
index 02696bdd0104..b95aaa76f9a4 100644
--- a/pkgs/development/python-modules/python-gitlab/default.nix
+++ b/pkgs/development/python-modules/python-gitlab/default.nix
@@ -12,13 +12,13 @@
 
 buildPythonPackage rec {
   pname = "python-gitlab";
-  version = "8.5.0";
+  version = "9.1.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "python_gitlab";
     inherit version;
-    hash = "sha256-YoUp7Ezh+ae6LBRbLPXk7sowFUGOUEsub7pwFxtrG1k=";
+    hash = "sha256-EEJjm9FCK/+CMUcr+3CBZs5PclK/fHjv4eX2AzJnv/o=";
   };
 
   build-system = [ setuptools ];
