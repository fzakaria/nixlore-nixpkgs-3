From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tree-sitter-c-sharp: 0.24.0 -> 0.25.1
Date: Sun, 27 Dec 2026 06:35:14 +0000
Message-ID: <607936.patch.8f6072e86295@nixpkgs.nixlore.dev>
In-Reply-To: <607936@nixpkgs.nixlore.dev>
References: <607936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607936/commits/8f6072e8629563689803dade8ba2bccfdcc0b526
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tree-sitter-c-sharp/default.nix          | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/tree-sitter-c-sharp/default.nix b/pkgs/development/python-modules/tree-sitter-c-sharp/default.nix
index 99c83b21edd2..cf33b08ce065 100644
--- a/pkgs/development/python-modules/tree-sitter-c-sharp/default.nix
+++ b/pkgs/development/python-modules/tree-sitter-c-sharp/default.nix
@@ -12,19 +12,19 @@
 
 buildPythonPackage rec {
   pname = "tree-sitter-c-sharp";
-  version = "0.24.0";
+  version = "0.25.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tree-sitter";
     repo = "tree-sitter-c-sharp";
     tag = "v${version}";
-    hash = "sha256-O1gIlpFNJOao/JsKgYkXxwkxLro0y5pPFIlEZhxfQyg=";
+    hash = "sha256-CANK7Ofumqc1EnY0LsSo2+zcXby5EaQG4QQysh8uG1c=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit src;
-    hash = "sha256-lV5uG7l+VFDtOL+xLpKaNuIXhB/H72d7gmZ+AuclWLU=";
+    hash = "sha256-lEbR+I3s2CSHxxZf0bBGCquX4I/V2xNN8+5O8MnvY5I=";
   };
 
   build-system = [
