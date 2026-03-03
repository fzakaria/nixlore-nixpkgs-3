From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pvlib: 0.15.2 -> 0.16.2
Date: Tue, 03 Mar 2026 21:16:23 +0000
Message-ID: <496340.patch.49444162bb23@nixpkgs.nixlore.dev>
In-Reply-To: <496340@nixpkgs.nixlore.dev>
References: <496340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496340/commits/49444162bb23f973e982b928d45660a565e44d7e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pvlib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pvlib/default.nix b/pkgs/development/python-modules/pvlib/default.nix
index 22b16d79197a..be2e96199837 100644
--- a/pkgs/development/python-modules/pvlib/default.nix
+++ b/pkgs/development/python-modules/pvlib/default.nix
@@ -20,12 +20,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pvlib";
-  version = "0.15.2";
+  version = "0.16.2";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-zt7GX2U2oh6mQ1HmUYluhJrJXLVCO1wZYmKVi0DPrBU=";
+    hash = "sha256-LV0UOTXp72H9PV3Jp+SZB5g9/cmXvRGyxldCVqYM4yw=";
   };
 
   build-system = [
