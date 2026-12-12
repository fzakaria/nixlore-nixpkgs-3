From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] python3Packages.pyotp: 2.12.4 -> 2.12.5
Date: Sat, 12 Dec 2026 15:20:39 +0000
Message-ID: <601400.patch.d1c431954cf7@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/d1c431954cf7324b652086a6b7174cade63ebc6c
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212152039.tzXNHUWNrdFrMg9EHR_nEzYOgHSkfJE5YKpuhxqyMd8@z>

Diff: https://github.com/pyauth/pyotp/compare/v2.12.4...v2.12.5

Changelog: https://github.com/pyauth/pyotp/blob/v2.12.5/Changes.rst
---
 pkgs/development/python-modules/pyotp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyotp/default.nix b/pkgs/development/python-modules/pyotp/default.nix
index a268dbafe173..2f49bae5270e 100644
--- a/pkgs/development/python-modules/pyotp/default.nix
+++ b/pkgs/development/python-modules/pyotp/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyotp";
-  version = "2.12.4";
+  version = "2.12.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pyauth";
     repo = "pyotp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-A7bKutavleVOReBmS19YJWtE/k3YGR30Un46KZvAoRE=";
+    hash = "sha256-6uKuPLQmcm0AUdtrelF0GwrzCR7YpOWXVf2ozcYwPWw=";
   };
 
   build-system = [
