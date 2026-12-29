From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fixup! blint: 4.0.1 -> 4.2.2
Date: Tue, 29 Dec 2026 03:38:38 +0000
Message-ID: <608792.patch.b975060bd025@nixpkgs.nixlore.dev>
In-Reply-To: <608792@nixpkgs.nixlore.dev>
References: <608792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608792/commits/b975060bd0250300c997d3ed71b3acff5e3f23d6
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blint/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/bl/blint/package.nix b/pkgs/by-name/bl/blint/package.nix
index 20e59dd2459c..7a3de8d62216 100644
--- a/pkgs/by-name/bl/blint/package.nix
+++ b/pkgs/by-name/bl/blint/package.nix
@@ -41,6 +41,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     oras
     orjson
     packageurl-python
+    pyelftools
     pydantic
     pyyaml
     rich
@@ -50,6 +51,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   pythonRelaxDeps = [
     "apsw"
+    "oras"
+    "pyelftools"
   ];
 
   pythonImportsCheck = [
