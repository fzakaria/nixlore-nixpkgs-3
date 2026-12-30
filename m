From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.systembridgeconnector: 5.33.0 -> 5.34.1
Date: Wed, 30 Dec 2026 12:07:26 +0000
Message-ID: <609405.patch.d1e85627cb54@nixpkgs.nixlore.dev>
In-Reply-To: <609405@nixpkgs.nixlore.dev>
References: <609405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609405/commits/d1e85627cb54e4979b320134dd230424c5a93317
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/systembridgeconnector/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/systembridgeconnector/default.nix b/pkgs/development/python-modules/systembridgeconnector/default.nix
index 85a4c5c91cb9..f9c827e6f0d3 100644
--- a/pkgs/development/python-modules/systembridgeconnector/default.nix
+++ b/pkgs/development/python-modules/systembridgeconnector/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "systembridgeconnector";
-  version = "5.33.0";
+  version = "5.34.1";
   pyproject = true;
 
   disabled = pythonOlder "3.14";
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     owner = "timmo001";
     repo = "system-bridge";
     tag = version;
-    hash = "sha256-oUHL2XjHVxy2RSnl0jN3OgzNFokVKfmUGHZh0vrbZUM=";
+    hash = "sha256-YxsHl+J4i3lzF9bicaxoKQWv0E1AIfrzpLRFc7LulKM=";
   };
 
   sourceRoot = "${src.name}/connector/python";
