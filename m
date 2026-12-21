From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-jsonpath: 2.3.0 -> 2.4.1
Date: Mon, 21 Dec 2026 13:41:09 +0000
Message-ID: <605544.patch.f4472a7be21d@nixpkgs.nixlore.dev>
In-Reply-To: <605544@nixpkgs.nixlore.dev>
References: <605544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605544/commits/f4472a7be21d3255c58a6302b309826615a2dddf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-jsonpath/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-jsonpath/default.nix b/pkgs/development/python-modules/python-jsonpath/default.nix
index 701763fb8433..f305e40bc88b 100644
--- a/pkgs/development/python-modules/python-jsonpath/default.nix
+++ b/pkgs/development/python-modules/python-jsonpath/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-jsonpath";
-  version = "2.3.0";
+  version = "2.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -17,7 +17,7 @@ buildPythonPackage (finalAttrs: {
     repo = "python-jsonpath";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-cKSd+Brz2DjyB6jI65Fn6qt+2EFQG0oCn4YQ/JYmaws=";
+    hash = "sha256-Z9kCoijsJEu/daEm4PUy1AFQHkfsP8rrK4SUBssGA/Y=";
   };
 
   build-system = [ hatchling ];
