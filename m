From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] python3Packages.venstarcolortouch: 0.22 -> 0.23
Date: Fri, 01 Jan 2027 23:56:14 +0000
Message-ID: <610364.patch.64892d9d5939@nixpkgs.nixlore.dev>
In-Reply-To: <610364@nixpkgs.nixlore.dev>
References: <610364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610364/commits/64892d9d593936ed8b41b0de8f1dec2be527c6d1
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/venstarcolortouch/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/venstarcolortouch/default.nix b/pkgs/development/python-modules/venstarcolortouch/default.nix
index 0f0b1fac84d8..ae6be6c9ef15 100644
--- a/pkgs/development/python-modules/venstarcolortouch/default.nix
+++ b/pkgs/development/python-modules/venstarcolortouch/default.nix
@@ -8,13 +8,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "venstarcolortouch";
-  version = "0.22";
+  version = "0.23";
   pyproject = true;
 
   src = fetchPypi {
     pname = "venstarcolortouch";
     inherit (finalAttrs) version;
-    hash = "sha256-R9BJmZcseYlFLcoDUxfH3M0FO5GVsDtw7smK2dmLlNo=";
+    hash = "sha256-zh8dGMasUq/w4uUgrGeh2dbf/NW8N60McDLkpAk8/Ko=";
   };
 
   build-system = [ setuptools ];
