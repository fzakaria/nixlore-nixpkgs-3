From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] python3Packages.pymc: 6.5.0 -> 6.5.1
Date: Sat, 02 Jan 2027 14:11:17 +0000
Message-ID: <610635.patch.42b8f28d23d2@nixpkgs.nixlore.dev>
In-Reply-To: <610635@nixpkgs.nixlore.dev>
References: <610635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610635/commits/42b8f28d23d245753760bb932b9c0485afe9f35a
X-GitHub-Login: imcvampire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pymc-devs/pymc/compare/v6.5.0...v6.5.1

Changelog: https://github.com/pymc-devs/pymc/releases/tag/v6.5.1
---
 pkgs/development/python-modules/pymc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pymc/default.nix b/pkgs/development/python-modules/pymc/default.nix
index ebf15158083d..c0149bd51250 100644
--- a/pkgs/development/python-modules/pymc/default.nix
+++ b/pkgs/development/python-modules/pymc/default.nix
@@ -24,14 +24,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pymc";
-  version = "6.5.0";
+  version = "6.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pymc-devs";
     repo = "pymc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-V6zTwg497J/F78wRb9y/1EJ4+HwJrm2rDr8/fqNQJTo=";
+    hash = "sha256-jL+3Pq6//WjaaQBVdOCERH75SmbSugHBBvXFDDTrszk=";
   };
 
   build-system = [
