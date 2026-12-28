From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.wapiti-swagger: 0.2.0 -> 0.3.1
Date: Mon, 28 Dec 2026 23:14:10 +0000
Message-ID: <608712.patch.d1eb139ed969@nixpkgs.nixlore.dev>
In-Reply-To: <608712@nixpkgs.nixlore.dev>
References: <608712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608712/commits/d1eb139ed969ea5cd830756aa8f2840a5b8c1b48
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228231410.hhMlHaWVnVkvoAh8K0cZjZtPoZ5ufuP2TRwP_quF7hM@z>

---
 pkgs/development/python-modules/wapiti-swagger/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/wapiti-swagger/default.nix b/pkgs/development/python-modules/wapiti-swagger/default.nix
index 58237edf8494..08e8ad8601b2 100644
--- a/pkgs/development/python-modules/wapiti-swagger/default.nix
+++ b/pkgs/development/python-modules/wapiti-swagger/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "wapiti-swagger";
-  version = "0.2.0";
+  version = "0.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "wapiti-scanner";
     repo = "wapiti_swagger";
     tag = finalAttrs.version;
-    hash = "sha256-TB0nxzAIeroYP2LjgIP2PzJNFem8Rw1ao7wTlPBHCfE=";
+    hash = "sha256-QE0XFU2sxmXc/2kUxtADyrlMzF7u5GrpMuDYybAJ5qM=";
   };
 
   build-system = [
