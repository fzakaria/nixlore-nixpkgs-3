From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pylitterbot: 2025.9.0 -> 2025.10.0
Date: Sat, 26 Dec 2026 13:39:40 +0000
Message-ID: <607639.patch.c9b266c16688@nixpkgs.nixlore.dev>
In-Reply-To: <607639@nixpkgs.nixlore.dev>
References: <607639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607639/commits/c9b266c16688e1e674dc0de4460ceddf7658953c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/natekspencer/pylitterbot/compare/2025.9.0...2025.10.0

Changelog: https://github.com/natekspencer/pylitterbot/releases/tag/2025.10.0
---
 pkgs/development/python-modules/pylitterbot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pylitterbot/default.nix b/pkgs/development/python-modules/pylitterbot/default.nix
index 075f405ec0e1..d03be6094331 100644
--- a/pkgs/development/python-modules/pylitterbot/default.nix
+++ b/pkgs/development/python-modules/pylitterbot/default.nix
@@ -20,7 +20,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pylitterbot";
-  version = "2025.9.0";
+  version = "2025.10.0";
   pyproject = true;
 
   __darwinAllowLocalNetworking = true;
@@ -29,7 +29,7 @@ buildPythonPackage (finalAttrs: {
     owner = "natekspencer";
     repo = "pylitterbot";
     tag = finalAttrs.version;
-    hash = "sha256-btlTthRH38BMv64BgbxkBMZjXbc06c0cOEfkzdjCSV8=";
+    hash = "sha256-ViEI6sla3ASbANsK+h7qEIV70k5km7amZ55wZp38PZQ=";
   };
 
   build-system = [
