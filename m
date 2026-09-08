From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] safeeyes: 3.6.1 -> 3.7.1
Date: Tue, 08 Sep 2026 01:39:57 +0000
Message-ID: <561119.patch.711bc85b6322@nixpkgs.nixlore.dev>
In-Reply-To: <561119@nixpkgs.nixlore.dev>
References: <561119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561119/commits/711bc85b6322ee6860b075b2d7a9d0afdcbcbd04
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/safeeyes/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sa/safeeyes/package.nix b/pkgs/by-name/sa/safeeyes/package.nix
index 5a3afc3de5f7..8b4742e17d71 100644
--- a/pkgs/by-name/sa/safeeyes/package.nix
+++ b/pkgs/by-name/sa/safeeyes/package.nix
@@ -19,12 +19,12 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "safeeyes";
-  version = "3.6.1";
+  version = "3.7.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-uU7tbZjq9XFWNPw5BFXAc7DpwI3fdMDotFQDBFXXCIE=";
+    hash = "sha256-LJ51ofD95wsUuiXwAmlgDbgRmRMOd0R+KcuaZ5hz3ZI=";
   };
 
   nativeBuildInputs = [
