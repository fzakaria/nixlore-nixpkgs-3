From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/19] python3Packages.holidays: 0.109 -> 0.111
Date: Sat, 19 Dec 2026 22:23:42 +0000
Message-ID: <604828.patch.2f6c17f9c979@nixpkgs.nixlore.dev>
In-Reply-To: <604828@nixpkgs.nixlore.dev>
References: <604828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604828/commits/2f6c17f9c979b83e7d76f53d068ffe4620464fbb
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219222342.C8taX8rHAh9RHtLKilqmm4VwHFOu9_frvmhnHYfK6CQ@z>

Diff: https://github.com/vacanza/holidays/compare/v0.109...v0.111

Changelog: https://github.com/vacanza/holidays/blob/v0.111/CHANGES.md
---
 pkgs/development/python-modules/holidays/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/holidays/default.nix b/pkgs/development/python-modules/holidays/default.nix
index a181f902f0a8..9878b0fc5f8a 100644
--- a/pkgs/development/python-modules/holidays/default.nix
+++ b/pkgs/development/python-modules/holidays/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "holidays";
-  version = "0.109";
+  version = "0.111";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "vacanza";
     repo = "holidays";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MN7K2vvq4cuE04XVVwCJ0evQhlQFOdaephboKzFSmVI=";
+    hash = "sha256-iRRS3zCxBx6UVNFWdRcOC3ncfB7k1Dod4qNv4QJREEk=";
   };
 
   build-system = [
