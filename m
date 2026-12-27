From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.riden: 2.1.0 -> 3.0.0
Date: Sun, 27 Dec 2026 02:27:08 +0000
Message-ID: <607866.patch.8330b35fd16d@nixpkgs.nixlore.dev>
In-Reply-To: <607866@nixpkgs.nixlore.dev>
References: <607866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607866/commits/8330b35fd16d90db5bbd52fc595ce2c6fd97c7d1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/riden/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/riden/default.nix b/pkgs/development/python-modules/riden/default.nix
index 886de677dfb3..ffff73e2e66a 100644
--- a/pkgs/development/python-modules/riden/default.nix
+++ b/pkgs/development/python-modules/riden/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "riden";
-  version = "2.1.0";
+  version = "3.0.0";
   pyproject = true;
 
   disabled = pythonOlder "3.14";
@@ -23,7 +23,7 @@ buildPythonPackage (finalAttrs: {
     owner = "acc15";
     repo = "riden";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZGLvw0W4xNmdl/HMIqqqcHUm1ZUWny6W7TR71ffi2Fk=";
+    hash = "sha256-Tw5dhvLf6VR4lvJWmFnalE92LXwXmEvFstZuFq7hogY=";
   };
 
   postPatch = ''
