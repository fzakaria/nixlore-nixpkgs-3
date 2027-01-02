From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pymc: 6.5.1 -> 6.5.2
Date: Sat, 02 Jan 2027 17:05:28 +0000
Message-ID: <610680.patch.52337816c735@nixpkgs.nixlore.dev>
In-Reply-To: <610680@nixpkgs.nixlore.dev>
References: <610680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610680/commits/52337816c73555b109d57986455e74edf21bd7d3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pymc-devs/pymc/compare/v6.5.1...v6.5.2

Changelog: https://github.com/pymc-devs/pymc/releases/tag/v6.5.2
---
 pkgs/development/python-modules/pymc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pymc/default.nix b/pkgs/development/python-modules/pymc/default.nix
index c0149bd51250..351064ddbceb 100644
--- a/pkgs/development/python-modules/pymc/default.nix
+++ b/pkgs/development/python-modules/pymc/default.nix
@@ -24,14 +24,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pymc";
-  version = "6.5.1";
+  version = "6.5.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pymc-devs";
     repo = "pymc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jL+3Pq6//WjaaQBVdOCERH75SmbSugHBBvXFDDTrszk=";
+    hash = "sha256-iHSdAVCuAG/XLzk8PpCG0R8AjXGZ8m6ExJUkrRCnZFw=";
   };
 
   build-system = [
