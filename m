From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-markdown-math: 0.10 -> 0.11
Date: Fri, 01 Jan 2027 05:47:36 +0000
Message-ID: <610060.patch.2a3e6c49a448@nixpkgs.nixlore.dev>
In-Reply-To: <610060@nixpkgs.nixlore.dev>
References: <610060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610060/commits/2a3e6c49a448a93fb235b5b708f90afefd83b22c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-markdown-math/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-markdown-math/default.nix b/pkgs/development/python-modules/python-markdown-math/default.nix
index 93e90e5316b8..008543c67bbb 100644
--- a/pkgs/development/python-modules/python-markdown-math/default.nix
+++ b/pkgs/development/python-modules/python-markdown-math/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-markdown-math";
-  version = "0.10";
+  version = "0.11";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mitya57";
     repo = "python-markdown-math";
     tag = finalAttrs.version;
-    hash = "sha256-mNea/gk6WHpdEbkt11QYRyrKFwgYlKbssCO4TDrNIy0=";
+    hash = "sha256-nlnNTTYiuZBWUZKCPYMBtkpPrhlyeCudjXqE9nzZWSg=";
   };
 
   build-system = [ setuptools ];
