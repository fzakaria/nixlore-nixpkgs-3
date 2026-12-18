From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.oelint-parser: 8.13.2 -> 8.14.0
Date: Fri, 18 Dec 2026 17:10:13 +0000
Message-ID: <604310.patch.ffd6ca4751fd@nixpkgs.nixlore.dev>
In-Reply-To: <604310@nixpkgs.nixlore.dev>
References: <604310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604310/commits/ffd6ca4751fd025a1dfa25c938c5d60cecd6fd58
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/priv-kweihmann/oelint-parser/releases/tag/8.14.0

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit 819950cc6bd99ffb9cde76576e0568041cbab07d)
---
 pkgs/development/python-modules/oelint-parser/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/oelint-parser/default.nix b/pkgs/development/python-modules/oelint-parser/default.nix
index a9f294b8cf23..b3faccd6e05c 100644
--- a/pkgs/development/python-modules/oelint-parser/default.nix
+++ b/pkgs/development/python-modules/oelint-parser/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "oelint-parser";
-  version = "8.13.2";
+  version = "8.14.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "priv-kweihmann";
     repo = "oelint-parser";
     tag = finalAttrs.version;
-    hash = "sha256-+r6ksbIdLxflCFCmiCTQEuUY5J9TeRFaLVjPQ3O35gE=";
+    hash = "sha256-J3c4JNCEeHCwgPddbGUl+LFI0CU3YQd5esqfYCp6dEw=";
   };
 
   pythonRelaxDeps = [ "regex" ];
