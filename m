From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.systembridgeconnector: 5.32.1 -> 5.33.0
Date: Mon, 16 Nov 2026 05:33:44 +0000
Message-ID: <588904.patch.017a73f32226@nixpkgs.nixlore.dev>
In-Reply-To: <588904@nixpkgs.nixlore.dev>
References: <588904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588904/commits/017a73f32226890e3d97a4d5be4e58cb4c23951d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/systembridgeconnector/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/systembridgeconnector/default.nix b/pkgs/development/python-modules/systembridgeconnector/default.nix
index 916344dab59c..85a4c5c91cb9 100644
--- a/pkgs/development/python-modules/systembridgeconnector/default.nix
+++ b/pkgs/development/python-modules/systembridgeconnector/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "systembridgeconnector";
-  version = "5.32.1";
+  version = "5.33.0";
   pyproject = true;
 
   disabled = pythonOlder "3.14";
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     owner = "timmo001";
     repo = "system-bridge";
     tag = version;
-    hash = "sha256-E5TbDUU48gp/+zG0uQtWJAQNsYwKdyn4gmqgQLwlaz8=";
+    hash = "sha256-oUHL2XjHVxy2RSnl0jN3OgzNFokVKfmUGHZh0vrbZUM=";
   };
 
   sourceRoot = "${src.name}/connector/python";
