From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/53] python3Packages.recipe-scrapers: 15.14.0 -> 15.15.1
Date: Thu, 19 Nov 2026 16:44:58 +0000
Message-ID: <590520.patch.3231a2994a69@nixpkgs.nixlore.dev>
In-Reply-To: <590520@nixpkgs.nixlore.dev>
References: <590520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590520/commits/3231a2994a69f9d0cd3640b97c759418c9edcae0
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/recipe-scrapers/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/recipe-scrapers/default.nix b/pkgs/development/python-modules/recipe-scrapers/default.nix
index bdff16b3f636..402ad6256fe1 100644
--- a/pkgs/development/python-modules/recipe-scrapers/default.nix
+++ b/pkgs/development/python-modules/recipe-scrapers/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "recipe-scrapers";
-  version = "15.14.0";
+  version = "15.15.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "hhursev";
     repo = "recipe-scrapers";
     tag = finalAttrs.version;
-    hash = "sha256-vnV+zWHIUIVzOEj0dK6SZt0+9+kUngbjFFW9aiy5MqA=";
+    hash = "sha256-1F/nYpM132WVqUTkt5wa/3PKtHsH7AJaplNttd3AT1Q=";
   };
 
   build-system = [ setuptools ];
