From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bond-async: 0.2.1 -> 0.2.3
Date: Tue, 15 Dec 2026 23:22:52 +0000
Message-ID: <602994.patch.9e2b1cdec6b4@nixpkgs.nixlore.dev>
In-Reply-To: <602994@nixpkgs.nixlore.dev>
References: <602994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602994/commits/9e2b1cdec6b4ac620813e78a46dd9ca7e73f00f0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bond-async/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bond-async/default.nix b/pkgs/development/python-modules/bond-async/default.nix
index 6f7ae08bbe4b..9eef765c6e7b 100644
--- a/pkgs/development/python-modules/bond-async/default.nix
+++ b/pkgs/development/python-modules/bond-async/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "bond-async";
-  version = "0.2.1";
+  version = "0.2.3";
 
   pyproject = true;
 
@@ -20,7 +20,7 @@ buildPythonPackage (finalAttrs: {
     owner = "bondhome";
     repo = "bond-async";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YRJHUOYFLf4dtQGIFKHLdUQxWTnZzG1MPirMsGvDor8=";
+    hash = "sha256-mJt12GofqKPmMBnrwPNUBVUXBxlvTMYV3xV5Skkjz8A=";
   };
 
   build-system = [ setuptools ];
