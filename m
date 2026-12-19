From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.exchangelib: 5.6.0 -> 5.6.1
Date: Sat, 19 Dec 2026 15:03:02 +0000
Message-ID: <604693.patch.4a3070a7ed63@nixpkgs.nixlore.dev>
In-Reply-To: <604693@nixpkgs.nixlore.dev>
References: <604693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604693/commits/4a3070a7ed63d2e2178cd739d1b6db4416502f53
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/exchangelib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/exchangelib/default.nix b/pkgs/development/python-modules/exchangelib/default.nix
index 8f1643fc73c5..cfcc5e9149d1 100644
--- a/pkgs/development/python-modules/exchangelib/default.nix
+++ b/pkgs/development/python-modules/exchangelib/default.nix
@@ -25,14 +25,14 @@
 
 buildPythonPackage rec {
   pname = "exchangelib";
-  version = "5.6.0";
+  version = "5.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ecederstrand";
     repo = "exchangelib";
     tag = "v${version}";
-    hash = "sha256-tmJq0AZLuOic63ziIr173lbz6sDF/u75Y2ASYnHHDTM=";
+    hash = "sha256-KBwJL1bQtkFLgC6g/glgx1KE7y1fzji2bGicEPgE+zU=";
   };
 
   pythonRelaxDeps = [ "defusedxml" ];
