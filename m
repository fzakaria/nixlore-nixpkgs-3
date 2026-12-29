From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fixup! blint: 4.0.1 -> 4.2.2
Date: Tue, 29 Dec 2026 03:38:38 +0000
Message-ID: <608792.patch.59febdccbd20@nixpkgs.nixlore.dev>
In-Reply-To: <608792@nixpkgs.nixlore.dev>
References: <608792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608792/commits/59febdccbd202254f0724be467647800a0fa7405
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blint/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/bl/blint/package.nix b/pkgs/by-name/bl/blint/package.nix
index 20e59dd2459c..6362feb229b7 100644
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
@@ -50,6 +51,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   pythonRelaxDeps = [
     "apsw"
+    "oras"
   ];
 
   pythonImportsCheck = [
