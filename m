From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] python3Packages.tinytag: 2.3.2 -> 2.3.3
Date: Sat, 12 Dec 2026 15:20:13 +0000
Message-ID: <601400.patch.63a523241bf5@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/63a523241bf5e64a97a33866e7ef6bdacb606e58
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tinytag/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tinytag/default.nix b/pkgs/development/python-modules/tinytag/default.nix
index 1cc1adb8e437..e6833cc8ed05 100644
--- a/pkgs/development/python-modules/tinytag/default.nix
+++ b/pkgs/development/python-modules/tinytag/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tinytag";
-  version = "2.3.2";
+  version = "2.3.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tinytag";
     repo = "tinytag";
     tag = finalAttrs.version;
-    hash = "sha256-uvP3g/3gb0Hfu6BYrZANKn6L/Y5F3Ikrt/GpcI2I22U=";
+    hash = "sha256-XbPP3evbvhAgZ6rBxeCjYfHfFrpgIbILyfkp4t/gaFw=";
   };
 
   build-system = [
