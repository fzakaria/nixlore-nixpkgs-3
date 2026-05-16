From: "Nana Abeka Otoo" <82911284+naotoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.prosemble: 2.1.0 -> 2.2.0
Date: Sat, 16 May 2026 12:53:18 +0000
Message-ID: <520903.patch.bad9a09056c1@nixpkgs.nixlore.dev>
In-Reply-To: <520903@nixpkgs.nixlore.dev>
References: <520903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520903/commits/bad9a09056c1a7125713175c619c71bd59218416
X-GitHub-Login: naotoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260516125318.PnZRocXtPlTatSZtCf2MBnm9ghOeo5nquNqq28XJm-M@z>

---
 pkgs/development/python-modules/prosemble/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/prosemble/default.nix b/pkgs/development/python-modules/prosemble/default.nix
index b5c534987adf..8751f154cb96 100644
--- a/pkgs/development/python-modules/prosemble/default.nix
+++ b/pkgs/development/python-modules/prosemble/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "prosemble";
-  version = "2.1.0";
+  version = "2.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "naotoo1";
     repo = "prosemble";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OpaUPOfiX5fCEOijUTn/o/fpYKy5g54fZzuMX8BKKE4=";
+    hash = "sha256-296Z1lHBcOVQbkfO7KlNnWe7f7xjbKFHJRfGUPaHKWY=";
   };
 
   build-system = [
