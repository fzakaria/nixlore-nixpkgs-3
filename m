From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.enocean-async: 0.20.1 -> 0.20.7
Date: Fri, 18 Dec 2026 04:26:17 +0000
Message-ID: <604061.patch.96275f9fe483@nixpkgs.nixlore.dev>
In-Reply-To: <604061@nixpkgs.nixlore.dev>
References: <604061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604061/commits/96275f9fe483a7d9dc697addcdc2c340c2f987d0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/enocean-async/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/enocean-async/default.nix b/pkgs/development/python-modules/enocean-async/default.nix
index e49701fcc098..d0a03280bd5f 100644
--- a/pkgs/development/python-modules/enocean-async/default.nix
+++ b/pkgs/development/python-modules/enocean-async/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "enocean-async";
-  version = "0.20.1";
+  version = "0.20.7";
   pyproject = true;
 
   disabled = pythonOlder "3.14";
@@ -21,7 +21,7 @@ buildPythonPackage (finalAttrs: {
     owner = "henningkerstan";
     repo = "enocean-async";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kVV6JE9M2UNdwl07qADg1kcUUB/+UV0i/B74NNjbn04=";
+    hash = "sha256-D5tME+dR3r+haEh4/HXN69fvIbpE20I0GjFAqqYIqZE=";
   };
 
   build-system = [ setuptools ];
