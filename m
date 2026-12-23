From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tinytag: 2.3.3 -> 2.3.4
Date: Wed, 23 Dec 2026 20:22:48 +0000
Message-ID: <606619.patch.edfd779786ff@nixpkgs.nixlore.dev>
In-Reply-To: <606619@nixpkgs.nixlore.dev>
References: <606619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606619/commits/edfd779786fffeb0bc34be7c38ebfcb40f02d9ec
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tinytag/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tinytag/default.nix b/pkgs/development/python-modules/tinytag/default.nix
index e6833cc8ed05..008c18af8434 100644
--- a/pkgs/development/python-modules/tinytag/default.nix
+++ b/pkgs/development/python-modules/tinytag/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tinytag";
-  version = "2.3.3";
+  version = "2.3.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tinytag";
     repo = "tinytag";
     tag = finalAttrs.version;
-    hash = "sha256-XbPP3evbvhAgZ6rBxeCjYfHfFrpgIbILyfkp4t/gaFw=";
+    hash = "sha256-Rxc1mZqwBTZLsUORz4FDcYHCm+Aw9DNajFCuNa5y/vA=";
   };
 
   build-system = [
