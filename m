From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pydivsufsort: 0.0.20 -> 0.0.23
Date: Mon, 14 Dec 2026 18:07:47 +0000
Message-ID: <602419.patch.6a35ae73711b@nixpkgs.nixlore.dev>
In-Reply-To: <602419@nixpkgs.nixlore.dev>
References: <602419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602419/commits/6a35ae73711b3e2c8c984051076fe02b3cfe260b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydivsufsort/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydivsufsort/default.nix b/pkgs/development/python-modules/pydivsufsort/default.nix
index 61c0036f2697..b358e811c000 100644
--- a/pkgs/development/python-modules/pydivsufsort/default.nix
+++ b/pkgs/development/python-modules/pydivsufsort/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pydivsufsort";
-  version = "0.0.20";
+  version = "0.0.23";
 
   pyproject = true;
 
@@ -19,7 +19,7 @@ buildPythonPackage (finalAttrs: {
   # https://github.com/louisabraham/pydivsufsort/issues/52
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-aFpXkfrl4gDOi3pOXVFbYVP/3nF1MxvQ34GkIRCK1N8=";
+    hash = "sha256-cIf1hgRdj5Bn7ZykSrh8ZthSrTyWdDF9LDs8ac4+pe0=";
   };
 
   patches = [
